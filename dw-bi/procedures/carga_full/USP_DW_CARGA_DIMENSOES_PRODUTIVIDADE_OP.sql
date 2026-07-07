-- ============================================================
-- Procedure: USP_DW_CARGA_DIMENSOES_PRODUTIVIDADE_OP
-- Schema: DW_BI
-- Papel: Carga full das dimensões do módulo de produtividade
--        operacional (colaboradores, tarefas) a partir das
--        views de staging homônimas
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_DIMENSOES_PRODUTIVIDADE_OP AS
BEGIN

    -- LIMPANDO TABELAS DIMENSÃO
    EXECUTE IMMEDIATE 'TRUNCATE TABLE DCOLABORADORES_OP';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE DTAREFAS_OP';

    -- POPULANDO TABELA DCOLABORADORES_OP
    INSERT INTO DCOLABORADORES_OP (
         COD_COLAB
        ,NOME
        ,TURNO
    )
    SELECT
         COD_COLABORADOR
        ,NOME_COLABORADOR
        ,TURNO
    FROM BI_ST.DCOLABORADORES_OP;

    -- POPULANDO TABELA DTAREFAS_OP
    INSERT INTO DTAREFAS_OP (
         COD_TAREFA
        ,DESCR_TAREFA
    )
    SELECT
         COD_TAREFA
        ,DESCR_TAREFA
    FROM BI_ST.DTAREFAS_OP;

    COMMIT;
END;