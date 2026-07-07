-- ============================================================
-- Tabela: d_cliente
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Dimensão de cliente — fonte para os relatórios do
--        DW de IA (populada via carga_d_cliente.py)
-- ============================================================

CREATE TABLE dw_ia.d_cliente (

    codparc         integer,
    nomeparc        varchar(255),
    razaosocial     varchar(255),
    tippessoa       varchar(10),

    codreg          integer,
    nomereg         varchar(255),
    codcid          integer,
    nomecid         varchar(255),

    ad_matriz       varchar(100),
    codparcmatriz   integer,

    seguimento      varchar(100),
    cap_int         varchar(100)
);