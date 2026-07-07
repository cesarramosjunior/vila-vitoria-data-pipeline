-- ============================================================
-- Procedure: USP_DW_CARGA_TOTAL_SLA_ENTREGA
-- Schema: DW_BI
-- Papel: Orquestra a carga completa do módulo de SLA de entrega
--        (dimensões seguidas de fatos)
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_TOTAL_SLA_ENTREGA AS
    BEGIN
    -- Executa a procedure das dimensões
    USP_DW_CARGA_DIMENSOES_SLA_ENTREGA;
    -- Executa a procedure das Fatos
    USP_DW_CARGA_FATO_SLA_ENTREGA;
END;