-- ============================================================
-- Tabela: FENTRADAS_TROCA_AUDITORIA
-- Schema: DW_BI
-- Papel: Fato de auditoria de trocas — mesma estrutura da view de
--        staging homônima, materializada como tabela no DW BI
-- ============================================================

CREATE TABLE "DW_BI"."FENTRADAS_TROCA_AUDITORIA" (

    "NUNOTA"           NUMBER(10,0),
    "SEQUENCIA"        NUMBER(5,0),
    "CODPROD"          NUMBER(10,0),
    "CODCOMPRADOR"     NUMBER(5,0),

    "LOCALORIG"        NUMBER(5,0),
    "LOCALDEST"        NUMBER,
    "COD_ORIGEM_TROCA" VARCHAR2(70),
    "COD_MOTIVO_TROCA" VARCHAR2(3),

    "DTNEG"            DATE,
    "QTDNEG"           FLOAT(126),
    "VLRUNIT"          FLOAT(126),
    "VLRTOT"           FLOAT(126),
    "VLRICMS"          FLOAT(126),
    "VLR_COM_ICMS"     NUMBER
);