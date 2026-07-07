-- ============================================================
-- Tabela: FPRODUTIVIDADE_OP
-- Schema: DW_BI
-- Papel: Fato de produtividade por colaborador/tarefa/turno —
--        mesma estrutura da view de staging homônima,
--        materializada como tabela no DW BI
-- ============================================================

CREATE TABLE "DW_BI"."FPRODUTIVIDADE_OP" (

    "COD_COLABORADOR" NUMBER(10,0),
    "COD_TAREFA"      NUMBER(10,0),

    "QTD_PEDIDO"       NUMBER(10,0),
    "QTD_PRODUTO"      NUMBER(10,0),
    "QTD_EMBALAGEM"    NUMBER(10,0),
    "QTD_CAIXAS"       NUMBER(10,0),

    "DATA_INICIO"      VARCHAR2(10),
    "HORA_INICIO"      VARCHAR2(8),
    "DATA_FIM"         VARCHAR2(10),
    "HORA_FIM"         VARCHAR2(8),
    "TEMPO_SEGUNDOS"   NUMBER(10,0),
    "DATA_TURNO"       VARCHAR2(10)
);