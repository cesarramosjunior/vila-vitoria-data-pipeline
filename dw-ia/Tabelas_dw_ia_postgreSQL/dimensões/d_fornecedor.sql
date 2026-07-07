-- ============================================================
-- Tabela: d_fornecedor
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Dimensão de fornecedor — fonte para os relatórios do
--        DW de IA (populada via carga_d_fornecedor.py)
-- ============================================================

CREATE TABLE dw_ia.d_fornecedor (

    codparc     numeric,
    nomeparc    varchar(100),
    razaosocial varchar(100),

    codend      numeric,
    endereco    varchar(69),
    numend      varchar(6),
    codbai      numeric,
    bairro      varchar(60),
    cidade      varchar(60),
    uf          varchar(2),
    cep         varchar(8),

    codreg      numeric,
    regiao      varchar(20)
);