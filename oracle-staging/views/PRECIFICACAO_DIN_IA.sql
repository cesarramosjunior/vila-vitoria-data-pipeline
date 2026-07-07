-- ============================================================
-- View: PRECIFICACAO_DIN_IA
-- Schema: BI_ST (Oracle Staging)
-- Papel: Fonte de dados para dw_ia.PRECIFICACAO_DIN_IA — parâmetros
--        de precificação dinâmica por item de nota (custos,
--        alíquotas, percentuais e preço de venda)
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."PRECIFICACAO_DIN_IA" (
    "NUNOTA",
    "CODPARC",
    "CODPROD",
    "SEQUENCIA",
    "VLRCUS",
    "ALIQICMS",
    "ALIQPIS",
    "ALIQCOFINS",
    "PERCVERBAS",
    "PERCFRETE",
    "PERCMC",
    "PERCCOM",
    "PERCIR",
    "PERCDESCMAX",
    "FATOR",
    "PRECOVENDA",
    "FATORDESC",
    "PRECOCHEIO",
    "TAXAPORTA",
    "PERCVERBAIMPOSTO",
    "TAXACARTAO",
    "CODCENCUS",
    "VLRUNIT"
) AS
SELECT
      PD.NUNOTA
    , C.CODPARC
    , I.CODPROD
    , PD.SEQUENCIA
    , PD.VLRCUS
    , PD.ALIQICMS
    , PD.ALIQPIS
    , PD.ALIQCOFINS
    , PD.PERCVERBAS
    , PD.PERCFRETE
    , PD.PERCMC
    , PD.PERCCOM
    , PD.PERCIR
    , PD.PERCDESCMAX
    , PD.FATOR
    , PD.PRECOVENDA
    , PD.FATORDESC
    , PD.PRECOCHEIO
    , PD.TAXAPORTA
    , PD.PERCVERBAIMPOSTO
    , PD.TAXACARTAO
    , C.CODCENCUS
    , I.VLRUNIT - (I.VLRDESC / I.QTDNEG) AS VLRUNIT

FROM AD_PREDIN2 PD

LEFT JOIN TGFITE I ON PD.NUNOTA    =