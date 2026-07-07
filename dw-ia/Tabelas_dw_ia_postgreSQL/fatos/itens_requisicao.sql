-- ============================================================
-- Tabela: itens_requisicao
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de itens de requisição (licitação/grandes contas) —
--        fonte para os relatórios do DW de IA (populada via
--        carga_itens_requisicao.py)
-- ============================================================

CREATE TABLE dw_ia.itens_requisicao (

    cod_parc            numeric,
    nu_unico            numeric,
    cod_cr              numeric,
    cod_usu_inclusao    numeric,
    codusu              numeric,
    tipo_requisicao     varchar(14),

    codprod             numeric,
    marca               varchar,
    marca_obg           varchar,

    dt_original         timestamp without time zone,
    dt_entrega          timestamp without time zone,
    dt_inclusao         timestamp without time zone,
    dtprevent           timestamp without time zone,

    entregue_no_prazo   varchar(30),
    pendente            varchar(1),

    qtd_pendente        numeric,
    qtdneg              double precision,
    qtdentregue         double precision,
    cod_comp            numeric
);