-- ============================================================
-- Tabela: FPEDIDOS_COMPRA_SLA_REQUISICAO
-- Schema: DW_BI
-- Papel: Fato de estoque em trânsito/pendências por produto e
--        local de origem (pendente, em trânsito, conferido)
-- ============================================================

CREATE TABLE "DW_BI"."FPEDIDOS_COMPRA_SLA_REQUISICAO" (

    "CODPROD"             NUMBER(10,0),
    "CODLOCALORIG"        NUMBER(5,0),

    "PENDENTEMARCAOBRIG"  NUMBER,
    "TRANSITO"            NUMBER,
    "CONFERIDO"           NUMBER
);