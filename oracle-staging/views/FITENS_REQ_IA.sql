-- ============================================================
-- View: FITENS_REQ_IA
-- Schema: BI_ST (Oracle Staging)
-- Papel: Fonte de dados para dw_ia.itens_requisicao — cruza
--        requisições (licitação/grandes contas) com prazo de
--        entrega, itens pendentes e comprador responsável
-- ============================================================

CREATE OR REPLACE FORCE EDITIONABLE VIEW "BI_ST"."FITENS_REQ_IA" (
    "COD_PARC",
    "NU_UNICO",
    "DT_ORIGINAL",
    "DT_ENTREGA",
    "ENTREGUE_NO_PRAZO",
    "COD_CR",
    "COD_USU_INCLUSAO",
    "TIPO_REQUISICAO",
    "CODUSU",
    "DT_INCLUSAO",
    "PENDENTE",
    "CODPROD",
    "QTD_PENDENTE",
    "COD_COMP",
    "QTDNEG",
    "QTDENTREGUE",
    "DTPREVENT",
    "MARCA_OBG",
    "MARCA"
) AS
WITH ENTREGA AS (
    -- Data de entrega efetiva: maior data de confirmação (ou movimento) por nota de origem
    SELECT
        V.NUNOTAORIG,
        MAX(COALESCE(C.AD_DTCONF, C.DTMOV)) AS DT_ENTREGA
    FROM TGFVAR V
    JOIN TGFCAB C ON C.NUNOTA = V.NUNOTA
    GROUP BY V.NUNOTAORIG
)
SELECT
      CAB.CODPARC       AS COD_PARC
    , CAB.NUNOTA         AS NU_UNICO
    , CAB.AD_DTPREVENT2  AS DT_ORIGINAL
    , E.DT_ENTREGA

    -- Classificação de SLA de entrega
    , CASE
          WHEN E.DT_ENTREGA IS NULL AND SYSDATE <= TRUNC(CAB.AD_DTPREVENT2) THEN 'NÃO ENTREGUE - DENTRO DO PRAZO'
          WHEN TRUNC(E.DT_ENTREGA) <= TRUNC(CAB.AD_DTPREVENT2)              THEN 'ENTREGUE NO PRAZO'
          WHEN TRUNC(E.DT_ENTREGA)  > TRUNC(CAB.AD_DTPREVENT2)              THEN 'ENTREGUE FORA DO PRAZO'
          ELSE 'NÃO ENTREGUE - FORA DO PRAZO'
      END                AS ENTREGUE_NO_PRAZO

    , CAB.CODCENCUS      AS COD_CR
    , CAB.CODUSUINC      AS COD_USU_INCLUSAO

    -- Tipo de requisição, conforme código de operação
    , CASE
          WHEN CAB.CODTIPOPER = 209 THEN 'LICITAÇÃO'
          ELSE 'GRANDES CONTAS'
      END                AS TIPO_REQUISICAO

    , CAB.CODUSU
    , CAB.DTNEG          AS DT_INCLUSAO
    , ITE.PENDENTE
    , ITE.CODPROD

    -- Quantidade pendente: só calculada quando o item está marcado como pendente
    , CASE
          WHEN ITE.PENDENTE = 'S' THEN (ITE.QTDNEG - ITE.QTDENTREGUE)
          ELSE NULL
      END                AS QTD_PENDENTE

    , G.CODVEND          AS COD_COMP
    , ITE.QTDNEG
    , ITE.QTDENTREGUE
    , CAB.DTPREVENT

    , CASE
          WHEN ITE.AD_PRODESPEC = 'S' THEN 'S'
          ELSE 'N'
      END                AS MARCA_OBG

    , P.MARCA

FROM TGFCAB CAB

LEFT JOIN ENTREGA                       E   ON E.NUNOTAORIG   = CAB.NUNOTA
     -- Busca via dblink: a coluna PENDENTE não é populada no staging
     -- devido à carga incremental (só o dado de produção tem esse campo atualizado)
     JOIN ERP_PRODUCAO.TGFITE@DBLINK_PROD ITE ON ITE.NUNOTA     = CAB.NUNOTA
     JOIN TGFPRO                          P   ON P.CODPROD      = ITE.CODPROD
     JOIN TGFRGV                          G   ON G.CODGRUPOPROD = P.CODGRUPOPROD

WHERE CAB.TIPMOV IN ('Q', 'J')
  AND CAB.CODTIPOPER IN (209, 277, 399)
  AND CAB.AD_DTPREVENT2 >= ADD_MONTHS(TRUNC(SYSDATE), -12);