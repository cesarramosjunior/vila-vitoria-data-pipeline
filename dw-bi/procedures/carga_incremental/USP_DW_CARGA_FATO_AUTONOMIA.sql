-- ============================================================
-- Procedure: USP_DW_CARGA_FATO_AUTONOMIA
-- Schema: DW_BI
-- Papel: Popula o fato MOVIMENTO_ESTOQUE_DW a partir da view de
--        staging MOVIMENTO_ESTOQUE (carga incremental por
--        acúmulo, sem TRUNCATE prévio)
-- ============================================================

create or replace PROCEDURE USP_DW_CARGA_FATO_AUTONOMIA AS
BEGIN

-- POPULANDO A TABELA MOVIMENTO_ESTOQUE
INSERT INTO MOVIMENTO_ESTOQUE_DW
(
     CODPROD
    ,COD_COMPRADOR
    ,CODLOCAL
    ,DTCONTAGEM
    ,QTD_ESTOQUE_BRUTO
    ,QTD_ESTOQUE_LIQUIDO
    ,CUSMEDICM
    ,VLR_ESTOQUE_BRUTO
)
SELECT * FROM BI_ST.MOVIMENTO_ESTOQUE;

    COMMIT;
    END;