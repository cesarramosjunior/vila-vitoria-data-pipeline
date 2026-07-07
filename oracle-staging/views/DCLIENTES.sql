-- ============================================================
-- View: DCLIENTES
-- Schema: BI_ST (Oracle Staging)
-- Papel: Dimensão de clientes — dados cadastrais, região, cidade,
--        segmento de atuação e classificação capital/interior
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."DCLIENTES" (
    "CODPARC",
    "NOMEPARC",
    "RAZAOSOCIAL",
    "TIPPESSOA",
    "CODREG",
    "NOMEREG",
    "CODCID",
    "NOMECID",
    "AD_MATRIZ",
    "CODPARCMATRIZ",
    "SEGUIMENTO",
    "CAP_INT"
) AS
SELECT
      P.CODPARC
    , P.NOMEPARC
    , P.RAZAOSOCIAL
    , P.TIPPESSOA
    , P.CODREG
    , R.NOMEREG
    , P.CODCID
    , C.NOMECID
    , P.AD_MATRIZ
    , P.CODPARCMATRIZ
    , VV_FUNC_RETPERFILSEGATUACAO(P.CODPARC) AS "SEGUIMENTO"
    , CASE
          WHEN R.NOMEREG IN ('ES - VITORIA', 'ES - SERRA', 'ES - CARIAC-VV-VIANA') THEN 'Capital'
          ELSE 'Interior'
      END AS "CAP_INT"

FROM TGFPAR P

LEFT JOIN TSIREG R ON R.CODREG = P.CODREG
LEFT JOIN TSICID C ON C.CODCID = P.CODCID

WHERE ATIVO = 'S';