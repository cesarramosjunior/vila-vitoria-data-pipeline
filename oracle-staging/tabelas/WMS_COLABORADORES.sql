-- ============================================================
-- Tabela: WMS_COLABORADORES
-- Schema: BI_ST (Oracle Staging)
-- Papel: Cadastro de colaboradores (WMS — Warehouse Management System)
-- ============================================================

CREATE TABLE "BI_ST"."WMS_COLABORADORES" (

    "COD_COLAB"  NUMBER(10,0),
    "NOME"       VARCHAR2(100),
    "TURNO"      NUMBER(2,0),
    "ATIVO"      VARCHAR2(1)
);