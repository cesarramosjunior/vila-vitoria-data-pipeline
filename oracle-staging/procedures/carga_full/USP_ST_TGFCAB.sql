-- ============================================================
-- Procedure: USP_ST_TGFCAB
-- Schema: BI_ST (Oracle Staging)
-- Papel: Carga da tabela TGFCAB a partir da base de produção
--        (via dblink), limitada aos últimos ~12 meses de DTFATUR
-- Estratégia: TRUNCATE + INSERT (full, com filtro de janela de datas)
-- ============================================================

CREATE OR REPLACE PROCEDURE USP_ST_TGFCAB AS
BEGIN
-- LIMPANDO A TABELA "TGFCAB"
EXECUTE IMMEDIATE 'TRUNCATE TABLE TGFCAB'; 
-- POPULANDO A TABELA TGFCAB
INSERT INTO TGFCAB 
(
    NUNOTA,
    NUMNOTA,
    CODCENCUS,
    CODVEND,
    ORDEMCARGA,
    DTFATUR,
    CODPARC,
    CODVEICULO,
    VLRNOTA,
    TIPMOV,
    CODTIPOPER,
    PESOBRUTO, 
    QTDVOL, 
    DTENTSAI,
    AD_TIPCOM,
    AD_MODENTREGA,
    CODEMP, 
    CIF_FOB,
    DTNEG,
    AD_DTPREVENT2,
    DTPREVENT,
    AD_DTCONF,
    DTMOV,
    CODUSUINC,
    CODUSU,
    PENDENTE,
    DHTIPOPER,
    STATUSNOTA,
    STATUSNFE,
    VLROUTROS,
    IRFRETIDO,
    VLRINSS,
    VLRIRF,
    ISSRETIDO,
    VLRISS,
    CODCONTATO,
    HRMOV,
    AD_DHAGENDAMENTO
)
SELECT
    NUNOTA,
    NUMNOTA,
    CODCENCUS,
    CODVEND,
    ORDEMCARGA,
    DTFATUR,
    CODPARC,
    CODVEICULO,
    VLRNOTA,
    TIPMOV,
    CODTIPOPER,
    PESOBRUTO, 
    QTDVOL, 
    DTENTSAI,
    AD_TIPCOM,
    AD_MODENTREGA,
    CODEMP, 
    CIF_FOB,
    DTNEG,
    AD_DTPREVENT2,
    DTPREVENT,
    AD_DTCONF,
    DTMOV,
    CODUSUINC,
    CODUSU,
    PENDENTE,
    DHTIPOPER,
    STATUSNOTA,
    STATUSNFE,
    VLROUTROS,
    IRFRETIDO,
    VLRINSS,
    VLRIRF,
    ISSRETIDO,
    VLRISS,
    CODCONTATO,
    HRMOV,
    AD_DHAGENDAMENTO
FROM
    ERP_PRODUCAO.TGFCAB@DBLINK_PROD
WHERE 
    DTFATUR >= TRUNC(ADD_MONTHS(SYSDATE, -12), 'YYYY') -- Primeiro dia do ano anterior
    AND DTFATUR < TRUNC(SYSDATE); -- Até o dia anterior ao atual
COMMIT;
END;