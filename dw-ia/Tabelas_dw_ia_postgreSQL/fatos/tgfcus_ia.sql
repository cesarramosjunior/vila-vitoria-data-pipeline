-- ============================================================
-- Tabela: tgfcus_ia
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de custo de produto — fonte para os relatórios do
--        DW de IA (populada via carga_tgfcus_ia.py)
-- ============================================================

CREATE TABLE dw_ia.tgfcus_ia (

    codprod     numeric,

    dtatual     timestamp without time zone,

    cusmed      numeric,
    cussemicm   numeric,
    cusmedicm   numeric
);