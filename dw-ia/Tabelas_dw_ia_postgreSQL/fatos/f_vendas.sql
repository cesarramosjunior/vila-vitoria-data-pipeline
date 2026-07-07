-- ============================================================
-- Tabela: f_vendas
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de vendas — principal fato do DW de IA (populada
--        via carga_f_vendas.py)
-- ============================================================

CREATE TABLE dw_ia.f_vendas (

    codemp          numeric NOT NULL,
    nunota          numeric NOT NULL,
    numnota         numeric NOT NULL,
    codtipoper      numeric NOT NULL,
    tipmov          varchar(1),

    codprod         numeric NOT NULL,
    codgrupoprod    numeric NOT NULL,
    ad_codclasse    numeric NOT NULL,
    grupo           varchar(15),

    codparc         numeric NOT NULL,
    codcencus       numeric NOT NULL,
    codvend         numeric NOT NULL,
    regiao_parceiro numeric NOT NULL,

    dtmov           timestamp without time zone,

    margem_tipo_prod double precision,
    qtdneg          double precision,
    vlrfatur        numeric,
    mc              numeric,
    qtd_total       numeric,

    cor_produto_cr      varchar(4000),
    classifvenda        varchar(4000),
    codclassifvenda     varchar(4000),
    segmento_atual      varchar(4000),
    grandes_contas      char(3)
);