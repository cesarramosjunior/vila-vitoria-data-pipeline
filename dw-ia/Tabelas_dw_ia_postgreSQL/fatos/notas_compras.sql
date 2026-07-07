-- ============================================================
-- Tabela: notas_compras
-- Schema: dw_ia (Supabase / PostgreSQL)
-- Papel: Fato de notas de compra — fonte para os relatórios do
--        DW de IA (populada via carga_notas_compras.py)
-- ============================================================

CREATE TABLE dw_ia.notas_compras (

    pedido          numeric NOT NULL,
    numnota         numeric NOT NULL,
    codprod         numeric NOT NULL,
    codcomprador    numeric,
    codparc         numeric NOT NULL,

    dtneg           timestamp without time zone,

    qtdneg          double precision,
    vlrtot          double precision
);