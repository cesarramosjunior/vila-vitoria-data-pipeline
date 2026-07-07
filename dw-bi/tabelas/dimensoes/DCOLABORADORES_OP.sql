-- ============================================================
-- Tabela: DCOLABORADORES_OP
-- Schema: DW_BI
-- Papel: Dimensão de colaboradores (operação) — código, nome,
--        turno e status ativo
-- ============================================================

CREATE TABLE "DW_BI"."DCOLABORADORES_OP" (

    "COD_COLAB"  NUMBER(10,0),
    "NOME"       VARCHAR2(100),
    "TURNO"      VARCHAR2(9),
    "ATIVO"      VARCHAR2(1)
);