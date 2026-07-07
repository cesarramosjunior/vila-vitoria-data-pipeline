-- ============================================================
-- View: D_PRODUTO
-- Schema: BI_ST (Oracle Staging)
-- Papel: Dimensão de produto — descrição, marca e hierarquia de
--        classificação (grupo, classe, tipo)
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."D_PRODUTO" (
    "CODPROD",
    "NOME_PRODUTO",
    "MARCA",
    "NOME_GRUPO",
    "NOME_CLASSE",
    "NOME_TIPO",
    "COMPLDESC",
    "CODVOL",
    "CODGRUPOPROD",
    "AD_MIXSOMAR",
    "AD_MIXCLEANPER"
) AS
SELECT
      PRO.CODPROD
    , PRO.DESCRPROD       AS NOME_PRODUTO
    , PRO.MARCA
    , GRU.DESCRGRUPOPROD  AS NOME_GRUPO
    , CLA.DESCRCLASSE     AS NOME_CLASSE
    , TIP.DESCRTIPPROD    AS NOME_TIPO
    , PRO.COMPLDESC
    , PRO.CODVOL
    , GRU.CODGRUPOPROD
    , AD_MIXSOMAR
    , AD_MIXCLEANPER

FROM TGFPRO PRO

LEFT JOIN TGFGRU    GRU ON PRO.CODGRUPOPROD = GRU.CODGRUPOPROD
LEFT JOIN AD_TVVCLA CLA ON CLA.CODCLASSE    = PRO.AD_CODCLASSE
                        AND CLA.CODGRUPOPROD = PRO.CODGRUPOPROD
LEFT JOIN AD_TVVCTP TIP ON TIP.CODCLASSE    = PRO.AD_CODCLASSE
                        AND TIP.CODTIPPROD   = PRO.AD_CODTIPPROD

WHERE PRO.ATIVO = 'S'
ORDER BY PRO.CODPROD DESC;