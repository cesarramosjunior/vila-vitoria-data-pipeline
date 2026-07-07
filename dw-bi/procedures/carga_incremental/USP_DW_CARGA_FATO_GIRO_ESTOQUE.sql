-- ============================================================
-- Procedure: USP_DW_CARGA_FATO_GIRO_ESTOQUE
-- Schema: DW_BI
-- Papel: Carga incremental da tabela FGIRO_ESTOQUE a partir da
--        view de staging homônima, filtrando por DT_ATUAL
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_FATO_GIRO_ESTOQUE AS 
BEGIN
--CARGA INCREMENTAL PARA TABELA FGIRO_ESTOQUE
INSERT INTO FGIRO_ESTOQUE(
      CODPROD
    , PRODUTO
    , MARCA
    , ESTOQUE
    , DIAS_SEM_VENDA
    , DT_ULT_VENDA
    , DT_ATUAL
    , CODCOMP
    , CODLOCAL
    , CUSMEDICM
  )  
    SELECT * FROM BI_ST.FGIRO_ESTOQUE
    WHERE DT_ATUAL > NVL((SELECT MAX(DT_ATUAL) FROM FGIRO_ESTOQUE), DATE '1900-01-01');
    COMMIT;
    END;