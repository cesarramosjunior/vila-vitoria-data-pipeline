-- ============================================================
-- Tabela: FGIRO_ESTOQUE
-- Schema: DW_BI
-- Papel: Fato de giro de estoque — dias sem venda, estoque atual
--        e custo médio ICMS por produto/local
-- ============================================================

CREATE TABLE "DW_BI"."FGIRO_ESTOQUE" (

    "CODPROD"        NUMBER(10,0),
    "PRODUTO"        VARCHAR2(40),
    "MARCA"          VARCHAR2(30),
    "CODCOMP"        NUMBER(5,0),
    "CODLOCAL"       NUMBER(3,0),

    "ESTOQUE"        NUMBER,
    "CUSMEDICM"      NUMBER,
    "DIAS_SEM_VENDA" NUMBER(38,0),

    "DT_ULT_VENDA"   DATE,
    "DT_ATUAL"       DATE
);