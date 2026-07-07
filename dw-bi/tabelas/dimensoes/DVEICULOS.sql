-- ============================================================
-- Tabela: DVEICULOS
-- Schema: DW_BI
-- Papel: Dimensão de veículo (para análise de custo de frete) —
--        placa, modelo, tipo e capacidade
-- ============================================================

CREATE TABLE "DW_BI"."DVEICULOS_CUSTO_FRETE" (

    "CODVEICULO"   NUMBER(10,0),
    "PLACA"        VARCHAR2(10),
    "MARCAMODELO"  VARCHAR2(30),
    "ESPECIETIPO"  VARCHAR2(22),
    "PROPRIO"      VARCHAR2(1),
    "CAPACIDADE"   FLOAT(126)
);