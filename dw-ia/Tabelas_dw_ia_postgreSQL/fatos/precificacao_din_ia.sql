-- ============================================================
-- Tabela: precificacao_din_ia
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de precificação dinâmica — fonte para os
--        relatórios do DW de IA (populada via
--        carga_PRECIFICACAO_DIN_IA.py)
-- ============================================================

CREATE TABLE dw_ia.precificacao_din_ia (

    nunota          numeric,
    codparc         numeric,
    codprod         numeric,
    sequencia       numeric,
    codcencus       numeric,

    vlrcus              double precision,
    aliqicms            double precision,
    aliqpis             double precision,
    aliqcofins          double precision,
    percverbas          double precision,
    percfrete           double precision,
    percmc              double precision,
    perccom             double precision,
    percir              double precision,
    percdescmax         double precision,
    fator               double precision,
    precovenda          double precision,
    fatordesc           double precision,
    precocheio          double precision,
    taxaporta           double precision,
    percverbaimposto    double precision,
    taxacartao          double precision,

    vlrunit         numeric
);