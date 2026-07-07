-- ============================================================
-- Tabela: WMS_ITENS_LOGISTICAS
-- Schema: BI_ST (Oracle Staging)
-- Papel: Cadastro de itens/produtos para controle logístico (WMS)
-- ============================================================

CREATE TABLE "BI_ST"."WMS_ITENS_LOGISTICAS" (

    "COD_PRODUTO"  NUMBER(10,0),
    "PRODUTO"      VARCHAR2(100),
    "SITUACAO"     VARCHAR2(1)
);