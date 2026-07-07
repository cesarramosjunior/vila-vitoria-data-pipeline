-- ============================================================
-- Tabela: fretes
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de fretes — fonte para os relatórios do DW de IA
--        (populada via carga_fretes.py)
-- ============================================================

CREATE TABLE dw_ia.fretes (

    codreg      numeric,
    codcencus   numeric,
    tipo        varchar,

    frete       numeric,
    meta        numeric,
    refano      numeric
);