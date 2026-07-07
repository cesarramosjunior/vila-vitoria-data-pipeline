-- ============================================================
-- View: FPRODUTIVIDADE_OP
-- Schema: BI_ST (Oracle Staging)
-- Papel: Produtividade por colaborador/tarefa/turno — agrega
--        pedidos, produtos, embalagens e tempo de execução
--        a partir de V_DADOS_TAREFAS
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."FPRODUTIVIDADE_OP" (
    "COD_COLABORADOR",
    "QTD_PEDIDO",
    "QTD_PRODUTO",
    "COD_TAREFA",
    "QTD_EMBALAGEM",
    "QTD_CAIXAS",
    "DATA_INICIO",
    "HORA_INICIO",
    "DATA_FIM",
    "HORA_FIM",
    "TEMPO_SEGUNDOS",
    "DATA_TURNO"
) AS
SELECT
      COD_COLAB              AS COD_COLABORADOR
    , COUNT(DISTINCT NUM_PEDIDO) AS QTD_PEDIDO
    , COUNT(DISTINCT CODITEM)    AS QTD_PRODUTO
    , TAREFAS_COD_TAREFA         AS COD_TAREFA
    , SUM(QTD_EMBALAGEM)         AS QTD_EMBALAGEM
    , SUM(QTD_CAIXAS)            AS QTD_CAIXAS
    , TO_CHAR(MIN(INICIO), 'DD/MM/YYYY') AS DATA_INICIO
    , TO_CHAR(MIN(INICIO), 'HH24:MI:SS') AS HORA_INICIO
    , TO_CHAR(MAX(FIM), 'DD/MM/YYYY')    AS DATA_FIM
    , TO_CHAR(MAX(FIM), 'HH24:MI:SS')    AS HORA_FIM

    -- Tempo total em segundos, descontando 1h de intervalo em dias úteis
    , ROUND(
          (MAX(FIM) - MIN(INICIO)) * 24 * 60 * 60
          - CASE
                WHEN TO_CHAR(MIN(INICIO), 'DY', 'NLS_DATE_LANGUAGE=ENGLISH') IN ('SAT', 'SUN')
                THEN 0
                ELSE 3600
            END
      , 2) AS TEMPO_SEGUNDOS

    -- Data do turno: tarefas iniciadas entre 00h-07h pertencem ao turno do dia anterior
    , CASE
          WHEN TO_NUMBER(TO_CHAR(INICIO, 'HH24')) BETWEEN 0 AND 7
          THEN TO_CHAR(TRUNC(FIM) - 1, 'DD/MM/YYYY')
          ELSE TO_CHAR(TRUNC(INICIO), 'DD/MM/YYYY')
      END AS DATA_TURNO

FROM V_DADOS_TAREFAS

WHERE NUM_PEDIDO IS NOT NULL

GROUP BY
    COD_COLAB,
    TAREFAS_COD_TAREFA,
    CASE
        WHEN TO_NUMBER(TO_CHAR(INICIO, 'HH24')) BETWEEN 0 AND 7
        THEN TO_CHAR(TRUNC(FIM) - 1, 'DD/MM/YYYY')
        ELSE TO_CHAR(TRUNC(INICIO), 'DD/MM/YYYY')
    END;