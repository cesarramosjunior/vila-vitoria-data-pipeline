-- ============================================================
-- Procedure: USP_DW_CARGA_TOTAL_SAC
-- Schema: DW_BI
-- Papel: Orquestra a carga completa do módulo de SAC
--        (dimensões seguidas de fatos)
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_TOTAL_SAC AS
BEGIN
    -- Executa a procedure das dimensões
    USP_DW_CARGA_DIMENSOES_SAC;
    -- Executa a procedure das Fatos
    USP_DW_CARGA_FATOS_SAC;
END;