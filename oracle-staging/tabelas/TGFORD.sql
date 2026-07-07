-- ============================================================
-- Tabela: TGFORD
-- Schema: BI_ST (Oracle Staging)
-- Papel: Ordens de carga/entrega (logística de transporte)
-- ============================================================

CREATE TABLE "BI_ST"."TGFORD" (

    -- Identificação da ordem
    "ORDEMCARGA"          NUMBER(10,0),
    "SITUACAO"            VARCHAR2(1),

    -- Transporte / entrega
    "AD_TIPENTREGA"       VARCHAR2(10),
    "CODPARCTRANSP"       NUMBER(10,0),
    "CODREG"              NUMBER(10,0),
    "CODVEICULO"          NUMBER(10,0),

    -- Quilometragem
    "KMINIC"              FLOAT(126),
    "KMFIN"                FLOAT(126),

    -- Controle de entregas
    "AD_QTDENTREGAS"      NUMBER(10,0),
    "AD_QTDENTREGASFINAL" NUMBER(10,0),
    "AD_DTRETORNO"        DATE
);