-- ============================================================
-- Tabela: dcomprador
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Dimensão de comprador — fonte para os relatórios do
--        DW de IA (populada via carga_dcomprador.py)
-- ============================================================

CREATE TABLE dw_ia.dcomprador (

    cod_comprador   numeric,
    nome_comprador  varchar(25)
);