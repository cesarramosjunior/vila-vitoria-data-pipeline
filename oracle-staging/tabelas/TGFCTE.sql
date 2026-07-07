-- ============================================================
-- Tabela: TGFCTE
-- Schema: BI_ST (Oracle Staging)
-- Papel: Contagem de estoque por produto/local (inventário físico)
-- ============================================================

CREATE TABLE "BI_ST"."TGFCTE" (

    "CODEMP"        NUMBER(5,0),
    "CODLOCAL"      NUMBER(5,0),
    "CODPROD"       NUMBER(10,0),
    "SEQUENCIA"     NUMBER(5,0),
    "DTCONTAGEM"    DATE,
    "QTDEST"        FLOAT(126),
    "AD_QTDESTLIQ"  FLOAT(126)
);