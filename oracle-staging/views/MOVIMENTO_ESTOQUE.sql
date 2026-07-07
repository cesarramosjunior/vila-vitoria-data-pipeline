-- ============================================================
-- View: MOVIMENTO_ESTOQUE
-- Schema: BI_ST (Oracle Staging)
-- Papel: Estoque por produto/local, cruzado com custo médio ICMS
--        mais recente e comprador responsável pelo grupo de produto
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."MOVIMENTO_ESTOQUE" (
    "CODPROD",
    "COD_COMPRADOR",
    "CODLOCAL",
    "DTCONTAGEM",
    "QTD_ESTOQUE_BRUTO",
    "QTD_ESTOQUE_LIQUIDO",
    "CUSMEDICM",
    "VLR_ESTOQUE_BRUTO"
) AS
WITH CTE_TGFCUS AS (
    -- Custo médio ICMS mais recente por produto, até o dia anterior
    SELECT
        C.DTATUAL,
        C.CODPROD,
        C.CUSMEDICM
    FROM TGFCUS C
    WHERE C.DTATUAL = (
              SELECT MAX(X.DTATUAL)
              FROM TGFCUS X
              WHERE X.CODPROD = C.CODPROD
                AND X.CODEMP  = C.CODEMP
                AND X.DTATUAL < TRUNC(SYSDATE)
          )
      AND C.CODEMP = 1
)
SELECT
      EST.CODPROD
    , COALESCE(COM.CODVEND, 0)                      AS COD_COMPRADOR
    , EST.CODLOCAL
    , EST.DTCONTAGEM
    , EST.QTDEST                                    AS QTD_ESTOQUE_BRUTO
    , EST.AD_QTDESTLIQ                              AS QTD_ESTOQUE_LIQUIDO
    , ROUND(C.CUSMEDICM, 2)                         AS CUSMEDICM
    , ROUND(ROUND(C.CUSMEDICM, 4) * EST.QTDEST, 2)  AS VLR_ESTOQUE_BRUTO

FROM TGFCTE EST

LEFT JOIN CTE_TGFCUS C ON EST.CODPROD       = C.CODPROD
JOIN      TGFPRO     PRO ON EST.CODPROD     = PRO.CODPROD
LEFT JOIN TGFRGV     COM ON PRO.CODGRUPOPROD = COM.CODGRUPOPROD

WHERE EST.CODEMP = 1
  AND EST.CODLOCAL IN (101, 103, 114, 105, 112, 111)
  AND EST.SEQUENCIA = 1
  AND PRO.CODGRUPOPROD NOT IN (4500000, 9900100)
  AND PRO.ATIVO = 'S';