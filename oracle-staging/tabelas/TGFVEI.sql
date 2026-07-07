-- ============================================================
-- Tabela: TGFVEI
-- Schema: BI_ST (Oracle Staging)
-- Papel: Cadastro de veículos (frota própria/terceirizada)
-- ============================================================

CREATE TABLE "BI_ST"."TGFVEI" (

    "CODVEICULO"   NUMBER(10,0),
    "PLACA"        VARCHAR2(10),
    "MARCAMODELO"  VARCHAR2(30),
    "ESPECIETIPO"  VARCHAR2(22),
    "PROPRIO"      VARCHAR2(1),
    "ATIVO"        VARCHAR2(1),
    "PESOMAX"      FLOAT(126)
);