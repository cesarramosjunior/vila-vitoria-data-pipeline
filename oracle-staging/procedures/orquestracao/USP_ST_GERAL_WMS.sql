-- ============================================================
-- Procedure: USP_ST_GERAL_WMS
-- Schema: BI_ST (Oracle Staging)
-- Papel: Orquestra a execução das procedures de carga do
--        staging vindas do sistema WMS (Warehouse Management)
-- ============================================================

create or replace PROCEDURE USP_ST_GERAL_WMS AS
BEGIN
    USP_V_DADOS_TAREFAS;
    USP_ST_WMS_TAREFAS;
    USP_ST_WMS_ITENS_LOGISTICAS;
    USP_ST_WMS_COLABORADORES;
    USP_ST_VOLUMES_CARGA;
    COMMIT;
END;