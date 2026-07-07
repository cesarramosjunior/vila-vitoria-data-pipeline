# =============================================================================
# CARGA INCREMENTAL — f_vendas
# Grupo Vila Vitória
# =============================================================================
# Descrição:
#   Carga incremental da tabela dw_ia.f_vendas.
#   Estratégia:
#     1. Busca a data máxima de dtmov que já existe no Supabase
#     2. Busca no Oracle só os registros com DTMOV > data máxima
#     3. Insere os novos registros no Supabase
#
#   Na primeira execução (tabela vazia), faz a carga full automaticamente.
#
# Como rodar:
#   pyenv exec python carga_f_vendas.py
# =============================================================================

import oracledb
import psycopg2
from psycopg2.extras import execute_values
import pandas as pd
import numpy as np

# =============================================================================
# CONFIGURAÇÕES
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
# CONEXÕES
# =============================================================================

conn_ora = oracledb.connect(
    user=ORA_USER,
    password=ORA_PASSWORD,
    dsn=f"{ORA_HOST}:{ORA_PORT}/{ORA_SERVICE}"
)

conn_pg = psycopg2.connect(
    host=PG_HOST,
    port=PG_PORT,
    dbname=PG_DBNAME,
    user=PG_USER,
    password=PG_PASSWORD
)

try:
    cursor_ora = conn_ora.cursor()
    cursor_pg  = conn_pg.cursor()

    cursor_pg.execute("SET statement_timeout = '0'")

    # =========================================================================
    # BUSCA A DATA MÁXIMA NO SUPABASE
    # =========================================================================

    cursor_pg.execute("SELECT MAX(dtmov) FROM dw_ia.f_vendas")
    data_max = cursor_pg.fetchone()[0]

    if data_max is None:
        # Tabela vazia — carga full
        print("  Tabela vazia no Supabase. Realizando carga full...")
        filtro_oracle = "WHERE ROWNUM <= 999999999"
        filtro_params = None
    else:
        # Incremental — só o que é maior que a data máxima
        print(f"  Data máxima no Supabase: {data_max.strftime('%Y-%m-%d')}")
        print(f"  Buscando registros com DTMOV > {data_max.strftime('%Y-%m-%d')}...")
        filtro_oracle = f"WHERE a.DTMOV > DATE '{data_max.strftime('%Y-%m-%d')}'"
        filtro_params = None

    # =========================================================================
    # LEITURA DO ORACLE
    # =========================================================================

    sql_oracle = f"""
        SELECT a.*, ROWNUM rn
        FROM F_VENDAS_IA a
        {filtro_oracle}
    """

    cursor_ora.execute(sql_oracle)
    colunas = [col[0].lower() for col in cursor_ora.description]

    total_inserido = 0

    while True:
        rows = cursor_ora.fetchmany(100000)
        if not rows:
            break

        df = pd.DataFrame(rows, columns=colunas)
        df = df.drop(columns=["rn"], errors="ignore")
        df = df.replace({pd.NaT: None, np.nan: None})
        df = df.loc[:, ~df.columns.duplicated()]

        cols       = ", ".join(df.columns)
        sql_insert = f"INSERT INTO dw_ia.f_vendas ({cols}) VALUES %s"
        dados      = [tuple(row) for row in df.itertuples(index=False, name=None)]

        execute_values(cursor_pg, sql_insert, dados, page_size=1000)
        conn_pg.commit()

        total_inserido += len(df)
        print(f"  {total_inserido} linhas inseridas...")

    if total_inserido == 0:
        print("  Nenhum registro novo encontrado. Tabela já está atualizada.")
    else:
        print(f"  Carga f_vendas finalizada! Total: {total_inserido} linhas inseridas no Supabase.")

finally:
    cursor_ora.close()
    cursor_pg.close()
    conn_ora.close()
    conn_pg.close()