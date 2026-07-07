-- ============================================================
-- Procedure: USP_DW_CARGA_FATOS_PRODUTIVIDADE_OP
-- Schema: DW_BI
-- Papel: Carga full de todos os fatos do módulo de
--        produtividade operacional (pedidos, produtividade
--        geral, produtividade de carregamento)
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_FATOS_PRODUTIVIDADE_OP AS
BEGIN

    -- LIMPANDO TABELAS FATO
    EXECUTE IMMEDIATE 'TRUNCATE TABLE FPEDIDO_OP';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE FPRODUTIVIDADE_OP';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE FPRODUTIVIDADE_CARREGAMENTO';

    -- POPULANDO TABELA FPEDIDO_OP
    INSERT INTO FPEDIDO_OP (
         NUM_PEDIDO
        ,COD_COLAB
        ,TAREFAS_COD_TAREFA
        ,DATA_TURNO
    )
    SELECT
         NUM_PEDIDO
        ,COD_COLAB
        ,COD_TAREFA
        ,DATA_TURNO
    FROM BI_ST.FPEDIDOS_PRODUTIVIDADE_OP;

    -- POPULANDO TABELA FPRODUTIVIDADE_OP
    INSERT INTO FPRODUTIVIDADE_OP (
     COD_COLABORADOR
    ,QTD_PEDIDO
    ,QTD_PRODUTO
    ,COD_TAREFA
    ,QTD_EMBALAGEM
    ,QTD_CAIXAS
    ,DATA_INICIO
    ,HORA_INICIO
    ,DATA_FIM
    ,HORA_FIM
    ,TEMPO_SEGUNDOS
    ,DATA_TURNO
    )
    SELECT
     COD_COLABORADOR
    ,QTD_PEDIDO
    ,QTD_PRODUTO
    ,COD_TAREFA
    ,QTD_EMBALAGEM
    ,QTD_CAIXAS
    ,DATA_INICIO
    ,HORA_INICIO
    ,DATA_FIM
    ,HORA_FIM
    ,TEMPO_SEGUNDOS
    ,DATA_TURNO
    FROM BI_ST.FPRODUTIVIDADE_OP;

    -- POPULANDO FPRODUTIVIDADE_CARREGAMENTO
    INSERT INTO FPRODUTIVIDADE_CARREGAMENTO (
         ORDEMCARGA                          
        ,CODCOLABORADOR                 
        ,CODVEICULO                     
        ,QTDPEDIDO                      
        ,QTDVOLUME                      
        ,PRIMEIRA_EXPEDICAO             
        ,ULTIMA_EXPEDICAO               
        ,DATA_TURNO                     
        ,TEMPO_SEGUNDOS    
    )
    SELECT
         ORDEMCARGA                          
        ,CODCOLABORADOR                 
        ,CODVEICULO                     
        ,QTDPEDIDO                      
        ,QTDVOLUME                      
        ,PRIMEIRA_EXPEDICAO             
        ,ULTIMA_EXPEDICAO               
        ,DATA_TURNO                     
        ,TEMPO_SEGUNDOS 
    FROM BI_ST.FPRODUTIVIDADE_CARREGAMENTO;

COMMIT;
END;