-- ============================================================
-- Tabela: estoque
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de estoque — fonte para os relatórios do
--        DW de IA (populada via carga_estoque.py)
-- ============================================================

CREATE TABLE dw_ia.estoque (

    codprod             numeric,
    cod_comprador       numeric,
    codlocal            numeric NOT NULL,

    dtcontagem          timestamp without time zone,

    qtd_estoque_bruto   double precision,
    qtd_estoque_liquido double precision,
    cusmedicm           numeric,
    vlr_estoque_bruto   numeric
);