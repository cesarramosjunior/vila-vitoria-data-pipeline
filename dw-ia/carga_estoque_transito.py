# =============================================================================
# CARGA ESTOQUE_TRANSITO — Oracle Staging → Supabase PostgreSQL
# Grupo Vila Vitória
# =============================================================================
# Descrição:
#   Lê a view FPEDIDOS_COMPRA_SLA_REQUISICAO do Oracle Staging e carrega na
#   tabela estoque_transito do schema dw_ia no Supabase.
#   A carga é FULL — apaga tudo e reinsere.
#
# Como rodar:
#   pyenv exec python carga_estoque_transito.py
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

CHUNK_SIZE = 100_000  # Quantidade de linhas lidas por vez (evita estouro de memória)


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

# Cursor — objeto que executa os comandos SQL no PostgreSQL
cursor_pg = postgres.cursor()
print("Supabase conectado com sucesso!")


# ── Limpeza da Tabela ─────────────────────────────────────────────────────────

print("Limpando tabela destino...")
cursor_pg.execute("TRUNCATE TABLE dw_ia.estoque_transito")
postgres.commit()  # Confirma a operação no banco
print("Tabela limpa com sucesso!")


# ── Carga em Chunks ───────────────────────────────────────────────────────────

offset = 0  # Posição inicial da leitura
total  = 0  # Contador total de linhas carregadas

print("Iniciando carga...")

while True:

    # Query com paginação — lê CHUNK_SIZE linhas por vez usando ROWNUM do Oracle
    query = f"""
        SELECT * FROM (
            SELECT a.*, ROWNUM rn FROM FPEDIDOS_COMPRA_SLA_REQUISICAO a
            WHERE ROWNUM <= {offset + CHUNK_SIZE}
        ) WHERE rn > {offset}
    """

    # Executa a query e carrega o resultado em um DataFrame (tabela em memória)
    df = pd.read_sql(query, oracle)

    # Coloca os nomes das colunas em minúsculo para compatibilidade com o PostgreSQL
    df.columns = [c.lower() for c in df.columns]

    # Remove a coluna auxiliar "rn" usada apenas para paginação
    df = df.drop(columns=["rn"])

    # Remove colunas duplicadas mantendo apenas a primeira ocorrência
    df = df.loc[:, ~df.columns.duplicated()]

    # Substitui NaT e NaN (valores vazios) por None (NULL no PostgreSQL)
    df = df.replace({pd.NaT: None, np.nan: None})

    # Se não veio nenhuma linha, significa que acabaram os dados — sai do loop
    if df.empty:
        break

    # Converte o DataFrame em lista de tuplas para inserção em lote
    registros = [tuple(row) for row in df.itertuples(index=False)]

    # Monta a lista de colunas para o INSERT
    cols = ", ".join(df.columns)

    # Insere o lote inteiro no Supabase de uma vez
    execute_values(
        cursor_pg,
        f"INSERT INTO dw_ia.estoque_transito ({cols}) VALUES %s",
        registros,
        page_size=1000  # Insere de 1000 em 1000 dentro do lote
    )

    # Confirma a inserção no banco
    postgres.commit()

    # Atualiza os contadores e avança para o próximo lote
    total  += len(df)
    offset += CHUNK_SIZE
    print(f"  {total:,} linhas carregadas...")

    # Se veio menos linhas que o tamanho do lote, chegou ao fim dos dados
    if len(df) < CHUNK_SIZE:
        break


# ── Finalização ───────────────────────────────────────────────────────────────

print(f"Carga finalizada! Total: {total:,} linhas inseridas no Supabase.")

# Fecha as conexões com os dois bancos
oracle.close()
postgres.close()