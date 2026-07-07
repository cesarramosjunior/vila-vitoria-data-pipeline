create or replace PROCEDURE USP_ST_TGFITE AS
BEGIN
MERGE INTO 
--DESTINO (MINHA TABELA TGFITE DO STAGIN)
TGFITE D
USING
-- BASE DE ORIGEM DA PRODUÇÃO
(
    SELECT
          NUNOTA
        , SEQUENCIA
        , CODPROD
        , QTDNEG
        , VLRTOT
        , VLRDESC
        , VLRREPRED
        , VLRSUBST
        , VLRIPI
        , USOPROD
        , CODEMP
        , CODLOCALORIG
        , CODVEND
        , DTALTER
        , AD_PERCDESC
        , PENDENTE
        , VLRUNIT
        , VLRICMS
        , AD_ORIGEMTROCA
        , AD_MOTIVOTROCA
        , AD_PRODESPEC
        , QTDENTREGUE
        , STATUSNOTA
    FROM
        ERP_PRODUCAO.TGFITE@DBLINK_PROD
    WHERE
        DTALTER >=
        (
            SELECT NVL(MAX(TRUNC(DTALTER)), DATE '1900-01-01')
            FROM TGFITE
        )
) O
-- RELACIONANDO DESTINO COM A BASE DE ORIGEM
ON (
       D.NUNOTA   = O.NUNOTA
   AND D.SEQUENCIA = O.SEQUENCIA
)
-- QUANDO TIVER MESMA NUNOTA + SEQUENCIA NO DESTINO EM RELAÇÃO A ORIGEM, FAÇA APENAS A ATUALIZAÇÃO PRA NÃO GERAR DUPLICIDADE
WHEN MATCHED THEN
    UPDATE SET
          D.CODPROD         = O.CODPROD
        , D.QTDNEG          = O.QTDNEG
        , D.VLRTOT          = O.VLRTOT
        , D.VLRDESC         = O.VLRDESC
        , D.VLRREPRED       = O.VLRREPRED
        , D.VLRSUBST        = O.VLRSUBST
        , D.VLRIPI          = O.VLRIPI
        , D.USOPROD         = O.USOPROD
        , D.CODEMP          = O.CODEMP
        , D.CODLOCALORIG    = O.CODLOCALORIG
        , D.CODVEND         = O.CODVEND
        , D.DTALTER         = O.DTALTER
        , D.AD_PERCDESC     = O.AD_PERCDESC
        , D.PENDENTE        = O.PENDENTE
        , D.VLRUNIT         = O.VLRUNIT
        , D.VLRICMS         = O.VLRICMS
        , D.AD_ORIGEMTROCA  = O.AD_ORIGEMTROCA
        , D.AD_MOTIVOTROCA  = O.AD_MOTIVOTROCA
        , D.AD_PRODESPEC    = O.AD_PRODESPEC
        , D.QTDENTREGUE     = O.QTDENTREGUE
        , D.STATUSNOTA      = O.STATUSNOTA
-- QUANDO NÃO EXISTIR MESMA NUNOTA + SEQUENCIA NO DESTINO EM RELAÇÃO A ORIGEM, AÍ SIM FAÇA O INSERT DESSAS LINHAS.
WHEN NOT MATCHED THEN
    INSERT
    (
          NUNOTA
        , SEQUENCIA
        , CODPROD
        , QTDNEG
        , VLRTOT
        , VLRDESC
        , VLRREPRED
        , VLRSUBST
        , VLRIPI
        , USOPROD
        , CODEMP
        , CODLOCALORIG
        , CODVEND
        , DTALTER
        , AD_PERCDESC
        , PENDENTE
        , VLRUNIT
        , VLRICMS
        , AD_ORIGEMTROCA
        , AD_MOTIVOTROCA
        , AD_PRODESPEC
        , QTDENTREGUE
        , STATUSNOTA
    )
    VALUES
    (
          O.NUNOTA
        , O.SEQUENCIA
        , O.CODPROD
        , O.QTDNEG
        , O.VLRTOT
        , O.VLRDESC
        , O.VLRREPRED
        , O.VLRSUBST
        , O.VLRIPI
        , O.USOPROD
        , O.CODEMP
        , O.CODLOCALORIG
        , O.CODVEND
        , O.DTALTER
        , O.AD_PERCDESC
        , O.PENDENTE
        , O.VLRUNIT
        , O.VLRICMS
        , O.AD_ORIGEMTROCA
        , O.AD_MOTIVOTROCA
        , O.AD_PRODESPEC
        , O.QTDENTREGUE
        , O.STATUSNOTA
    );
COMMIT;
END;