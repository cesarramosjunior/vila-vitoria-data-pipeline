-- ============================================================
-- Procedure: USP_DW_CARGA_TOTAL_CUSTOFRETE
-- Schema: DW_BI
-- Papel: Orquestra a carga completa do módulo de custo de frete
--        (dimensões seguidas de fatos)
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_TOTAL_CUSTOFRETE AS
    BEGIN
    -- Executa a procedure das dimensões
    USP_DW_CARGA_DIMENSOES_CUSTOFRETE;
    -- Executa a procedure das Fatos
    USP_DW_CARGA_FATOS_CUSTOFRETE;
END;