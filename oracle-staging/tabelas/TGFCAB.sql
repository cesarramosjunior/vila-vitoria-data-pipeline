-- ============================================================
-- Tabela: TGFCAB
-- Schema: BI_ST (Oracle Staging)
-- Papel: Cabeçalho de notas/movimentações (base para views de
--        vendas, fretes, notas de compra, etc.)
-- ============================================================

CREATE TABLE "BI_ST"."TGFCAB" (

    -- Identificação da nota
    "NUNOTA"           NUMBER(10,0),
    "NUMNOTA"          NUMBER(10,0),
    "TIPMOV"           VARCHAR2(1),
    "CODTIPOPER"       NUMBER(5,0),
    "STATUSNOTA"       VARCHAR2(1),
    "STATUSNFE"        VARCHAR2(1),
    "PENDENTE"         VARCHAR2(1),

    -- Parceiro / vendedor / centro de custo
    "CODPARC"          NUMBER(10,0),
    "CODVEND"          NUMBER(5,0),
    "CODCENCUS"        NUMBER(10,0),
    "CODCONTATO"       NUMBER(5,0),
    "CODEMP"           NUMBER(5,0),

    -- Logística
    "ORDEMCARGA"       NUMBER(10,0),
    "CODVEICULO"       NUMBER(10,0),
    "PESOBRUTO"        FLOAT(126),
    "QTDVOL"           NUMBER(10,0),
    "CIF_FOB"          VARCHAR2(1),
    "AD_TIPCOM"        VARCHAR2(15),
    "AD_MODENTREGA"    VARCHAR2(20),

    -- Valores financeiros
    "VLRNOTA"          FLOAT(126),
    "VLROUTROS"        FLOAT(126),
    "VLRINSS"          FLOAT(126),
    "VLRIRF"           FLOAT(126),
    "VLRISS"           FLOAT(126),
    "IRFRETIDO"        VARCHAR2(1),
    "ISSRETIDO"        VARCHAR2(1),

    -- Datas e controle
    "DTMOV"            DATE,
    "DTFATUR"          DATE,
    "DTNEG"            DATE,
    "DTENTSAI"         DATE,
    "DTPREVENT"        DATE,
    "AD_DTPREVENT2"    DATE,
    "AD_DTCONF"        DATE,
    "AD_DHAGENDAMENTO" DATE,
    "DHTIPOPER"        DATE,
    "HRMOV"            NUMBER(10,0),

    -- Auditoria
    "CODUSUINC"        NUMBER(5,0),
    "CODUSU"           NUMBER(5,0)
);