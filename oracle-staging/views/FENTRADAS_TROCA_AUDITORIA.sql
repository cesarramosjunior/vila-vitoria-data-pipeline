-- ============================================================
-- View: FENTRADAS_TROCA_AUDITORIA
-- Schema: BI_ST (Oracle Staging)
-- Papel: Auditoria de trocas — relaciona nota de troca, produto,
--        comprador, local de origem/destino e valores (com ICMS)
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."FENTRADAS_TROCA_AUDITORIA" (
    "NUNOTA",
    "CODPROD",
    "CODCOMPRADOR",
    "LOCALORIG",
    "LOCALDEST",
    "COD_ORIGEM_TROCA",
    "COD_MOTIVO_TROCA",
    "DTNEG",
    "QTDNEG",
    "VLRUNIT",
    "VLRTOT",
    "VLRICMS",
    "VLR_COM_ICMS",
    "SEQUENCIA"
) AS
SELECT
      C.NUNOTA
    , I.CODPROD
    , G.CODVEND                                     AS CODCOMPRADOR
    , I.CODLOCALORIG                                AS LOCALORIG

    -- Local de destino: busca o item "espelho" da troca (mesma nota, sequência invertida)
    , (SELECT CODLOCALORIG
       FROM TGFITE II
       WHERE II.NUNOTA = I.NUNOTA
         AND II.SEQUENCIA = (I.SEQUENCIA * -1))      AS LOCALDEST

    , COALESCE(I.AD_ORIGEMTROCA, 'AUD')              AS COD_ORIGEM_TROCA
    , COALESCE(SUBSTR(I.AD_MOTIVOTROCA, 1, 2), 'AUD') AS COD_MOTIVO_TROCA
    , C.DTNEG
    , I.QTDNEG
    , I.VLRUNIT
    , I.VLRTOT
    , I.VLRICMS
    , I.VLRTOT + I.VLRICMS                           AS VLR_COM_ICMS
    , I.SEQUENCIA

FROM TGFCAB_TROCA C

LEFT JOIN  TGFITE I ON C.NUNOTA = I.NUNOTA
INNER JOIN TGFPRO PRO ON PRO.CODPROD = I.CODPROD
LEFT JOIN  TGFRGV G ON G.CODGRUPOPROD = PRO.CODGRUPOPROD

WHERE (SELECT CODLOCALORIG
       FROM TGFITE II
       WHERE II.NUNOTA = I.NUNOTA
         AND II.SEQUENCIA = (I.SEQUENCIA * -1)) IN (105, 111)
  AND C.DTNEG < TRUNC(SYSDATE)  -- até o dia anterior ao atual
  AND I.SEQUENCIA > 0;