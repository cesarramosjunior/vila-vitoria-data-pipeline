-- ============================================================
-- Tabela: d_produtos
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Dimensão de produto — fonte para os relatórios do
--        DW de IA (populada via carga_d_produtos.py)
-- ============================================================

CREATE TABLE dw_ia.d_produtos (

    codprod         numeric,
    descrprod       varchar(40),
    complemento     varchar(40),
    marca           varchar(30),

    codgrupoprod    numeric,
    descrgrupo      varchar(30),

    ad_codclasse    numeric,
    descrclasse     varchar(100),

    ad_codtipprod   numeric,
    descrtipprod    varchar(100),

    ad_codsubtipo   numeric,
    descrsubtipo    varchar(100),

    codemptam       numeric,
    descrtamemb     varchar(100),

    margem          numeric,
    comprador       varchar(4000),

    mix_somar       varchar(10),
    mix_cleanper    varchar(10),
    cod_barra       varchar(15)
);