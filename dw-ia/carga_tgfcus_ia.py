# =============================================================================
# CARGA TGFCUS_IA — Oracle Staging → Supabase PostgreSQL
# Grupo Vila Vitória
# =============================================================================
# Descrição:
#   Lê a view TGFCUS_IA do Oracle Staging e carrega na tabela
#   tgfcus_ia do schema dw_ia no Supabase.
#   A carga é FULL — apaga tudo e reinsere.
#
# Como rodar:
#   pyenv exec python carga_tgfcus_ia.py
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

# =============================================================================
# PARÂMETROS DA CARGA
# =============================================================================
TABELA_DESTINO = "dw_ia.tgfcus_ia"
VIEW_ORIGEM    = "TGFCUS_IA"
CHUNK_SIZE     = 100_000

# =============================================================================
# CONEXÕES
# =============================================================================
print("Conectando ao Oracle Staging...")
conn_ora = oracledb.connect(
    user=ORA_USER,
    password=ORA_PASSWORD,
    dsn=f"{ORA_HOST}:{ORA_PORT}/{ORA_SERVICE}"
)

print("Conectando ao Supabase...")
conn_pg = psycopg2.connect(
    host=PG_HOST,
    port=PG_PORT,
    dbname=PG_DBNAME,
    user=PG_USER,
    password=PG_PASSWORD
)

cursor_ora = conn_ora.cursor()
cursor_pg  = conn_pg.cursor()

# =============================================================================
# TRUNCATE — limpa a tabela destino antes de recarregar
# =============================================================================
print(f"Truncando {TABELA_DESTINO}...")
cursor_pg.execute(f"TRUNCATE TABLE {TABELA_DESTINO}")
conn_pg.commit()

# =============================================================================
# CARGA EM CHUNKS — leitura paginada via ROWNUM para evitar estouro de memória
# =============================================================================
offset = 0
total  = 0

while True:
    sql = f"""
        SELECT * FROM (
            SELECT a.*, ROWNUM rn FROM {VIEW_ORIGEM} a
            WHERE ROWNUM <= {offset + CHUNK_SIZE}
        ) WHERE rn > {offset}
    """
    cursor_ora.execute(sql)
    rows    = cursor_ora.fetchall()
    columns = [desc[0].lower() for desc in cursor_ora.description]

    if not rows:
        break

    df = pd.DataFrame(rows, columns=columns)

    # Remove colunas duplicadas que podem aparecer em views Oracle
    df = df.loc[:, ~df.columns.duplicated()]

    # Remove coluna auxiliar de paginação
    if "rn" in df.columns:
        df = df.drop(columns=["rn"])

    # Trata nulos — converte NaT e NaN para None (compatível com psycopg2)
    df = df.replace({pd.NaT: None, np.nan: None})

    # Monta e executa o INSERT em lote
    cols        = ", ".join(df.columns)
    values_list = [tuple(row) for row in df.itertuples(index=False, name=None)]

    execute_values(
        cursor_pg,
        f"INSERT INTO {TABELA_DESTINO} ({cols}) VALUES %s",
        values_list,
        page_size=1000
    )
    conn_pg.commit()

    total  += len(df)
    offset += CHUNK_SIZE
    print(f"  {total} linhas carregadas...")

    if len(rows) < CHUNK_SIZE:
        break

# =============================================================================
# FECHAMENTO DAS CONEXÕES
# =============================================================================
cursor_ora.close()
cursor_pg.close()
conn_ora.close()
conn_pg.close()

print(f"\nCarga finalizada! {TABELA_DESTINO} — {total} linhas carregadas com sucesso.")