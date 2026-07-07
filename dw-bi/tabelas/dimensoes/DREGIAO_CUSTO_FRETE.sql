-- ============================================================
-- Tabela: DREGIAO_CUSTO_FRETE
-- Schema: DW_BI
-- Papel: Dimensão de região (para análise de custo de frete) —
--        classificação capital/interior, UF e estado
-- ============================================================

CREATE TABLE "DW_BI"."DREGIAO_CUSTO_FRETE" (

    "CODREG"   NUMBER(10,0),
    "REGIAO"   VARCHAR2(20),
    "CAP_INT"  VARCHAR2(8),
    "UF"       VARCHAR2(2),
    "ESTADO"   VARCHAR2(14)
);