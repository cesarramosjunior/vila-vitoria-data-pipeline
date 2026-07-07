# =============================================================================
# CARGA PRECIFICACAO_DIN_IA — Oracle Staging → Supabase PostgreSQL
# Grupo Vila Vitória
# =============================================================================
# Descrição:
#   Lê a view PRECIFICACAO_DIN_IA do Oracle Staging e carrega na tabela
#   dw_ia.PRECIFICACAO_DIN_IA no Supabase. A carga é FULL (truncate + insert).
#
# CORREÇÃO APLICADA (junho/2026):
#   O script anterior usava paginação via ROWNUM sem ORDER BY garantido.
#   O Oracle não garante ordem estável em views sem ORDER BY explícito,
#   causando linhas puladas (faltando) e linhas duplicadas entre chunks.
#   Solução: paginação via ROW_NUMBER() OVER (ORDER BY NUNOTA, SEQUENCIA),
#   que garante ordem determinística e cobertura 100% das linhas.
#
# Como rodar:
#   pyenv exec python carga_PRECIFICACAO_DIN_IA.py
# =============================================================================


# ── Bibliotecas ───────────────────────────────────────────────────────────────

# Biblioteca que carrega as variáveis do .env para dentro do ambiente
from dotenv import load_dotenv

# Biblioteca para ler as variáveis do .env que foram carregadas
import os

# Biblioteca para conectar ao banco Oracle
import oracledb

# Biblioteca para conectar ao PostgreSQL (Supabase)
import psycopg2

# Função especial para inserir muitas linhas de uma vez no PostgreSQL
from psycopg2.extras import execute_values

# Biblioteca para organizar os dados em memória como uma tabela
import pandas as pd

# Biblioteca para tratar valores nulos numéricos
import numpy as np

# Carrega as variáveis do arquivo .env para o ambiente
load_dotenv()


# ── Configurações Oracle Staging ──────────────────────────────────────────────

ORA_HOST     = os.getenv("ORA_HOST")            # Endereço IP do servidor Oracle Staging
ORA_PORT     = int(os.getenv("ORA_PORT"))       # Porta padrão do Oracle
ORA_SERVICE  = os.getenv("ORA_SERVICE")         # Nome do serviço do banco Oracle
ORA_USER     = os.getenv("ORA_USER")            # Usuário do banco Oracle
ORA_PASSWORD = os.getenv("ORA_PASSWORD")        # Senha do banco Oracle


# ── Configurações Supabase PostgreSQL ─────────────────────────────────────────

PG_HOST     = os.getenv("PG_HOST")              # Endereço do Session Pooler (IPv4)
PG_PORT     = int(os.getenv("PG_PORT"))         # Porta padrão do PostgreSQL
PG_DBNAME   = os.getenv("PG_DBNAME")            # Nome do banco de dados no Supabase
PG_USER     = os.getenv("PG_USER")              # Usuário no formato do Pooler
PG_PASSWORD = os.getenv("PG_PASSWORD")          # Senha do banco de dados do Supabase


# ── Configurações da Carga ────────────────────────────────────────────────────

CHUNK_SIZE = 100_000


# ── Conexões ──────────────────────────────────────────────────────────────────

print("Conectando ao Oracle Staging...")
oracle = oracledb.connect(
    user=ORA_USER,
    password=ORA_PASSWORD,
    host=ORA_HOST,
    port=ORA_PORT,
    service_name=ORA_SERVICE
)
print("Oracle conectado com sucesso!")

print("Conectando ao Supabase...")
postgres = psycopg2.connect(
    user=PG_USER,
    password=PG_PASSWORD,
    host=PG_HOST,
    port=PG_PORT,
    dbname=PG_DBNAME
)
cursor_pg = postgres.cursor()
print("Supabase conectado com sucesso!")


# ── Limpeza da Tabela ─────────────────────────────────────────────────────────

print("Limpando tabela destino...")
cursor_pg.execute("TRUNCATE TABLE dw_ia.PRECIFICACAO_DIN_IA")
postgres.commit()
print("Tabela limpa com sucesso!")


# ── Carga em Chunks com paginação estável ─────────────────────────────────────
#
# IMPORTANTE: usamos ROW_NUMBER() OVER (ORDER BY NUNOTA, SEQUENCIA) em vez de
# ROWNUM para garantir que a ordem seja determinística e estável entre chunks.
#
# Com ROWNUM puro (sem ORDER BY), o Oracle pode retornar linhas em ordem
# diferente a cada acesso à view, causando:
#   - Linhas puladas (aparecem antes do offset e são ignoradas)
#   - Linhas duplicadas (aparecem depois do offset e são lidas duas vezes)
#
# ROW_NUMBER() com ORDER BY fixo resolve isso completamente.

offset = 0
total  = 0

print("Iniciando carga...")

while True:

    query = f"""
        SELECT * FROM (
            SELECT a.*, ROW_NUMBER() OVER (ORDER BY a.NUNOTA, a.SEQUENCIA) rn
            FROM PRECIFICACAO_DIN_IA a
        )
        WHERE rn > {offset} AND rn <= {offset + CHUNK_SIZE}
    """

    df = pd.read_sql(query, oracle)

    # Nomes das colunas em minúsculo para compatibilidade com PostgreSQL
    df.columns = [c.lower() for c in df.columns]

    # Remove a coluna auxiliar de paginação
    df = df.drop(columns=["rn"])

    # Se não veio nenhuma linha, chegou ao fim dos dados
    if df.empty:
        break

    # Tratamento de nulos (NaT de datas Oracle e NaN de numéricos)
    df = df.replace({pd.NaT: None, np.nan: None})

    # Remove colunas duplicadas (proteção contra views com colunas repetidas)
    df = df.loc[:, ~df.columns.duplicated()]

    # Trata caracteres especiais que o Windows não consegue codificar
    for col in df.select_dtypes(include='object').columns:
        df[col] = df[col].apply(
            lambda x: x.encode('utf-8', errors='replace').decode('utf-8')
            if isinstance(x, str) else x
        )

    # Converte para lista de tuplas para inserção em lote
    registros = [tuple(row) for row in df.itertuples(index=False)]

    cols = ", ".join(df.columns)

    execute_values(
        cursor_pg,
        f"INSERT INTO dw_ia.PRECIFICACAO_DIN_IA ({cols}) VALUES %s",
        registros,
        page_size=1000
    )

    postgres.commit()

    total  += len(df)
    offset += CHUNK_SIZE
    print(f"  {total:,} linhas carregadas...")

    if len(df) < CHUNK_SIZE:
        break


# ── Validação pós-carga ───────────────────────────────────────────────────────
#
# Verifica se há linhas duplicadas na tabela destino após a carga.
# O critério de aceite é: count(*) = count(distinct nunota || '-' || sequencia)

print("\nValidando integridade da carga...")
cursor_pg.execute("""
    SELECT
        COUNT(*)                                        AS total_linhas,
        COUNT(DISTINCT nunota::text || '-' || sequencia::text) AS chaves_unicas
    FROM dw_ia.PRECIFICACAO_DIN_IA
""")
row = cursor_pg.fetchone()
total_linhas  = row[0]
chaves_unicas = row[1]

if total_linhas == chaves_unicas:
    print(f"  Validação OK: {total_linhas:,} linhas, sem duplicatas.")
else:
    duplicatas = total_linhas - chaves_unicas
    print(f"  ATENÇÃO: {total_linhas:,} linhas totais, {chaves_unicas:,} chaves únicas.")
    print(f"  → {duplicatas:,} linhas duplicadas detectadas. Investigar a view de origem.")


# ── Finalização ───────────────────────────────────────────────────────────────

print(f"\nCarga finalizada! Total: {total:,} linhas inseridas no Supabase.")

oracle.close()
postgres.close()