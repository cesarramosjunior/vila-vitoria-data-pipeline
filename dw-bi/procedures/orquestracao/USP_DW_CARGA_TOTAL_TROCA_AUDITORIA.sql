-- ============================================================
-- Procedure: USP_DW_CARGA_TOTAL_TROCA_AUDITORIA
-- Schema: DW_BI
-- Papel: Orquestra a carga completa do módulo de auditoria de
--        troca (dimensões seguidas de fatos)
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_TOTAL_TROCA_AUDITORIA AS
BEGIN
    -- Executa a procedure das dimensões
    USP_DW_CARGA_DIMENSOES_TROCA_AUDITORIA;
    -- Executa a procedure das Fatos
    USP_DW_CARGA_FATOS_TROCA_AUDITORIA;
END;