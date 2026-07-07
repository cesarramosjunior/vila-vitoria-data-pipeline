-- ============================================================
-- Tabela: d_local
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Dimensão de local — fonte para os relatórios do
--        DW de IA (populada via carga_d_local.py)
-- ============================================================

CREATE TABLE dw_ia.d_local (

    codlocal    numeric,
    descrlocal  varchar(40),
    autonomia   varchar(10)
);