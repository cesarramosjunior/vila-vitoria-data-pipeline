-- ============================================================
-- Tabela: D_PRODUTO_PRAZO_ESTOQUE
-- Schema: DW_BI
-- Papel: Dimensão de produto (para análise de prazo/estoque) —
--        descrição, marca e hierarquia de classificação
-- ============================================================

CREATE TABLE "DW_BI"."D_PRODUTO_PRAZO_ESTOQUE" (

    "CODPROD"          NUMBER(10,0),
    "NOME_PRODUTO"     VARCHAR2(40),
    "COMPLDESC"        VARCHAR2(40),
    "MARCA"            VARCHAR2(30),

    "CODGRUPOPROD"     NUMBER(10,0),
    "NOME_GRUPO"       VARCHAR2(30),
    "NOME_CLASSE"      VARCHAR2(100),
    "NOME_TIPO"        VARCHAR2(100),

    "CODVOL"           VARCHAR2(2),
    "AD_MIXSOMAR"      VARCHAR2(10),
    "AD_MIXCLEANPER"   VARCHAR2(10)
);