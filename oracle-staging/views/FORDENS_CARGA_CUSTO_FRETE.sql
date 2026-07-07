-- ============================================================
-- View: FORDENS_CARGA_CUSTO_FRETE
-- Schema: BI_ST (Oracle Staging)
-- Papel: Custo de frete por ordem de carga, cruzando nota fiscal,
--        ordem de carga, parceiro e peso bruto total dos itens
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."FORDENS_CARGA_CUSTO_FRETE" (
    "ORDEM DE CARGA",
    "VLRFRETE",
    "NUMERO UNICO",
    "NUMERO NF",
    "VLRNOTA",
    "PESOBRUTO",
    "QTDVOL",
    "DTENTSAI",
    "DT RETORNO",
    "CODPARC",
    "CODVEICULO",
    "CODREG",
    "AD_TIPCOM",
    "TIPO DE ENTREGA",
    "MODELO DE ENTREGA",
    "CLIENTE",
    "CODPARCTRANSP",
    "KMRODADO",
    "QTDENTREGAS",
    "QTDENTREGASFIN"
) AS
SELECT
      NT.ORDEMCARGA                            AS "ORDEM DE CARGA"
    , CASE
          WHEN FT.VLRFRETE IS NULL THEN 0
          ELSE FT.VLRFRETE
      END                                       AS VLRFRETE
    , NT.NUNOTA                                 AS "NUMERO UNICO"
    , NT.NUMNOTA                                AS "NUMERO NF"
    , NT.VLRNOTA
    , IT.PESO_BRUTO_TOTAL                       AS "PESOBRUTO"
    , NT.QTDVOL
    , NT.DTENTSAI
    , TO_CHAR(OD.AD_DTRETORNO, 'DD/MM/YYYY')     AS "DT RETORNO"
    , NT.CODPARC
    , OD.CODVEICULO
    , OD.CODREG
    , NT.AD_TIPCOM
    , OD.AD_TIPENTREGA                          AS "TIPO DE ENTREGA"
    , NT.AD_MODENTREGA                          AS "MODELO DE ENTREGA"
    , P.NOMEPARC                                AS "CLIENTE"
    , OD.CODPARCTRANSP
    , OD.KMFIN - OD.KMINIC                       AS "KMRODADO"
    , OD.AD_QTDENTREGAS                         AS "QTDENTREGAS"
    , OD.AD_QTDENTREGASFINAL                    AS "QTDENTREGASFIN"

FROM TGFCAB NT

LEFT JOIN TGFORD    OD ON OD.ORDEMCARGA = NT.ORDEMCARGA
LEFT JOIN AD_FECFRE FT ON FT.ORDEMCARGA = NT.ORDEMCARGA
LEFT JOIN TGFPAR    P  ON P.CODPARC     = NT.CODPARC
LEFT JOIN TGFVEI    V  ON OD.CODVEICULO = V.CODVEICULO

LEFT JOIN (
    SELECT
        I.NUNOTA,
        SUM(I.QTDNEG * PRO.PESOBRUTO) AS PESO_BRUTO_TOTAL
    FROM TGFITE I
    JOIN TGFPRO PRO ON PRO.CODPROD = I.CODPROD
    GROUP BY I.NUNOTA
) IT ON IT.NUNOTA = NT.NUNOTA

WHERE NT.TIPMOV IN ('V', 'E')
  AND OD.AD_TIPENTREGA NOT IN ('S', 'R', 'D')
  AND OD.SITUACAO NOT IN ('A');