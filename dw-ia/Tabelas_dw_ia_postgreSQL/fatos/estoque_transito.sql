-- ============================================================
-- Tabela: estoque_transito
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de estoque em trânsito/pendências — fonte para os
--        relatórios do DW de IA (populada via
--        carga_estoque_transito.py)
-- ============================================================

CREATE TABLE dw_ia.estoque_transito (

    codprod             numeric,
    codlocalorig        numeric,

    pendentemarcaobrig  numeric,
    transito            numeric,
    conferido           numeric
);