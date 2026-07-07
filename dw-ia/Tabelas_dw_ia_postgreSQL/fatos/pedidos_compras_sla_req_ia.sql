-- ============================================================
-- Tabela: pedidos_compras_sla_req_ia
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de SLA de pedidos de compra/requisição — fonte
--        para os relatórios do DW de IA (populada via
--        carga_pedidos_compras.py)
-- ============================================================

CREATE TABLE dw_ia.pedidos_compras_sla_req_ia (

    nunota              numeric,
    codparc             numeric,
    codprod             numeric,
    codlocalorig        numeric,
    codcomp             numeric,

    dtneg               date,

    pendentemarcaobrig  numeric,
    transito            numeric,
    conferido           numeric
);