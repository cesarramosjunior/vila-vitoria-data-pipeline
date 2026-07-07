-- ============================================================
-- Tabela: f_prazo_medio_compra
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de prazo médio de compra — fonte para os
--        relatórios do DW de IA (populada via
--        carga_f_prazo_medio_compra.py)
-- ============================================================

CREATE TABLE dw_ia.f_prazo_medio_compra (

    codtipoper      numeric NOT NULL,
    nufin           numeric NOT NULL,
    numnota         numeric NOT NULL,
    nunota          numeric NOT NULL,

    codparc         numeric NOT NULL,
    razaosocial     varchar(100),
    vendedor        varchar(25),

    dtneg           timestamp without time zone,
    dtvenc          timestamp without time zone,
    dhbaixa         timestamp without time zone,
    dtentsai        timestamp without time zone,
    prevent         timestamp without time zone,
    dataapresent    timestamp without time zone,

    parcelas        varchar(43),
    vlrdesdob       double precision,

    prazo           numeric NOT NULL,
    prazo_venc      numeric NOT NULL,
    fator           numeric,
    atraso          numeric NOT NULL,
    fatoratraso     numeric
);