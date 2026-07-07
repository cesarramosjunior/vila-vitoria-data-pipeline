-- ============================================================
-- Tabela: TGFFIN
-- Schema: BI_ST (Oracle Staging)
-- Papel: Financeiro — títulos a pagar/receber vinculados às notas
-- ============================================================

CREATE TABLE "BI_ST"."TGFFIN" (

    -- Identificação do título
    "NUFIN"          NUMBER(10,0),
    "NUNOTA"         NUMBER(10,0),
    "NUMNOTA"        NUMBER(10,0),
    "DESDOBRAMENTO"  VARCHAR2(2),
    "RECDESP"        VARCHAR2(5),
    "PROVISAO"       VARCHAR2(1),

    -- Parceiro / vendedor / centro de custo
    "CODPARC"        NUMBER(10,0),
    "CODVEND"        NUMBER(5,0),
    "CODCENCUS"      NUMBER(10,0),

    -- Valores
    "VLRDESDOB"      FLOAT(126),

    -- Datas
    "DTNEG"          DATE,
    "DTVENCINIC"     DATE,
    "DTVENC"         DATE,
    "DHBAIXA"        DATE
);