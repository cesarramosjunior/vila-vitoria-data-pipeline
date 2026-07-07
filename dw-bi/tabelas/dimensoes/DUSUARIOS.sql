-- ============================================================
-- Tabela: DUSUARIOS
-- Schema: DW_BI
-- Papel: Dimensão de usuários do módulo de SAC
-- ============================================================

CREATE TABLE "DW_BI"."DUSUARIOS_SAC" (

    "CODUSU"    NUMBER(5,0) NOT NULL ENABLE,
    "NOMEUSU"   VARCHAR2(20),
    "CODGRUPO"  NUMBER(5,0),

    CONSTRAINT "DUSUARIOS_SAC_PK" PRIMARY KEY ("CODUSU")
);