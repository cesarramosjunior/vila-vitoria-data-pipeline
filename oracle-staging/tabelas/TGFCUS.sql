-- ============================================================
-- Tabela: TGFCUS
-- Schema: BI_ST (Oracle Staging)
-- Papel: Custos do produto (médio, com/sem ICMS, reposição, gerencial)
-- ============================================================

CREATE TABLE "BI_ST"."TGFCUS" (

    "CODPROD"     NUMBER(10,0),
    "CODEMP"      NUMBER(5,0),
    "CUSMED"      FLOAT(126),
    "CUSMEDICM"   FLOAT(126),
    "CUSSEMICM"   FLOAT(126),
    "CUSREP"      FLOAT(126),
    "CUSGER"      FLOAT(126),
    "CUSMEDCALC"  CHAR(1),
    "DTATUAL"     DATE
);