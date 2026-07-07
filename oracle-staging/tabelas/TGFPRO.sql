-- ============================================================
-- Tabela: TGFPRO
-- Schema: BI_ST (Oracle Staging)
-- Papel: Cadastro de produtos (descrição, marca, classificação)
-- ============================================================

CREATE TABLE "BI_ST"."TGFPRO" (

    -- Identificação
    "CODPROD"         NUMBER(10,0),
    "DESCRPROD"       VARCHAR2(40),
    "COMPLDESC"       VARCHAR2(40),
    "REFERENCIA"      VARCHAR2(15),
    "ATIVO"           VARCHAR2(1),

    -- Classificação
    "CODGRUPOPROD"    NUMBER(10,0),
    "AD_CODCLASSE"    NUMBER(10,0),
    "AD_CODTIPPROD"   NUMBER(10,0),
    "AD_CODSUBTIPO"   NUMBER(10,0),
    "AD_CODIGO"       NUMBER(10,0),
    "TIPOKIT"         VARCHAR2(1),

    -- Marca
    "MARCA"           VARCHAR2(30),
    "CODMARCA"        NUMBER(10,0),

    -- Características físicas
    "CODVOL"          VARCHAR2(2),
    "PESOBRUTO"       FLOAT(126),

    -- Mix (parâmetros comerciais adicionais)
    "AD_MIXSOMAR"     VARCHAR2(10),
    "AD_MIXCLEANPER"  VARCHAR2(10)
);