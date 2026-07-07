-- ============================================================
-- Procedure: USP_DW_CARGA_TOTAL_PRODUTIVIDADE_OP
-- Schema: DW_BI
-- Papel: Orquestra a carga completa do módulo de produtividade
--        operacional (dimensões seguidas de fatos)
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_TOTAL_PRODUTIVIDADE_OP AS
    BEGIN
    -- Executa a procedure das dimensões
    USP_DW_CARGA_DIMENSOES_PRODUTIVIDADE_OP;
    -- Executa a procedure das Fatos
    USP_DW_CARGA_FATOS_PRODUTIVIDADE_OP;
END;