-- ============================================================
-- Tabela: TGFITE
-- Schema: BI_ST (Oracle Staging)
-- Papel: Itens de nota (produtos, quantidades e valores por item)
-- ============================================================

CREATE TABLE "BI_ST"."TGFITE" (

    -- Identificação do item
    "NUNOTA"          NUMBER(10,0),
    "SEQUENCIA"       NUMBER(5,0),
    "CODPROD"         NUMBER(10,0),
    "STATUSNOTA"      VARCHAR2(1),
    "PENDENTE"        VARCHAR2(1),
    "USOPROD"         VARCHAR2(1),

    -- Empresa / local / vendedor
    "CODEMP"          NUMBER(5,0),
    "CODLOCALORIG"    NUMBER(5,0),
    "CODVEND"         NUMBER(5,0),

    -- Quantidades
    "QTDNEG"          FLOAT(126),
    "QTDENTREGUE"     FLOAT(126),

    -- Valores
    "VLRUNIT"         FLOAT(126),
    "VLRTOT"          FLOAT(126),
    "VLRDESC"         FLOAT(126),
    "AD_PERCDESC"     FLOAT(126),
    "VLRREPRED"       FLOAT(126),
    "VLRSUBST"        FLOAT(126),
    "VLRIPI"          FLOAT(126),
    "VLRICMS"         FLOAT(126),

    -- Troca / produto especial
    "AD_ORIGEMTROCA"  VARCHAR2(70),
    "AD_MOTIVOTROCA"  VARCHAR2(70),
    "AD_PRODESPEC"    VARCHAR2(10),

    -- Datas
    "DTALTER"         DATE
);