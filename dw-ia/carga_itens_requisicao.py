# =============================================================================
# CARGA ITENS_REQUISICAO — Oracle Staging → Supabase PostgreSQL
# Grupo Vila Vitória
# =============================================================================
# Descrição:
#   Lê a view FITENS_REQ_IA do Oracle Staging e carrega na tabela
#   itens_requisicao do schema dw_ia no Supabase.
#   A carga é FULL — apaga tudo e reinsere.
#
# Como rodar:
#   pyenv exec python carga_itens_requisicao.py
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
cursor_pg.execute("TRUNCATE TABLE dw_ia.itens_requisicao")
postgres.commit()
print("Tabela limpa com sucesso!")


# ── Carga em Chunks ───────────────────────────────────────────────────────────

offset = 0
total  = 0

print("Iniciando carga...")

while True:

    query = f"""
        SELECT * FROM (
            SELECT a.*, ROWNUM rn FROM FITENS_REQ_IA a
            WHERE ROWNUM <= {offset + CHUNK_SIZE}
        ) WHERE rn > {offset}
    """

    df = pd.read_sql(query, oracle)

    df.columns = [c.lower() for c in df.columns]

    df = df.drop(columns=["rn"])

    df = df.replace({pd.NaT: None, np.nan: None})

    df = df.loc[:, ~df.columns.duplicated()]

    if df.empty:
        break

    registros = [tuple(row) for row in df.itertuples(index=False)]

    cols = ", ".join(df.columns)

    execute_values(
        cursor_pg,
        f"INSERT INTO dw_ia.itens_requisicao ({cols}) VALUES %s",
        registros,
        page_size=1000
    )

    postgres.commit()

    total  += len(df)
    offset += CHUNK_SIZE
    print(f"  {total:,} linhas carregadas...")

    if len(df) < CHUNK_SIZE:
        break


# ── Finalização ───────────────────────────────────────────────────────────────

print(f"Carga finalizada! Total: {total:,} linhas inseridas no Supabase.")

oracle.close()
postgres.close()
