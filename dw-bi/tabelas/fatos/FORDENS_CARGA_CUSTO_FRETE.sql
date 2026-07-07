-- ============================================================
-- Tabela: FORDENS_CARGA_CUSTO_FRETE
-- Schema: DW_BI
-- Papel: Fato de custo de frete por ordem de carga — mesma
--        estrutura da view de staging homônima, materializada
--        como tabela no DW BI
-- ============================================================

CREATE TABLE "DW_BI"."FORDENS_CARGA_CUSTO_FRETE" (

    "ORDEM_DE_CARGA"     NUMBER(10,0),
    "NUMERO_UNICO"       NUMBER(10,0),
    "NUMERO_NF"          NUMBER(10,0),

    "CODPARC"            NUMBER(10,0),
    "CLIENTE"            VARCHAR2(100),
    "CODPARCTRANSP"      NUMBER(10,0),
    "CODVEICULO"         NUMBER(10,0),
    "CODREG"             NUMBER(10,0),

    "TIPO_DE_ENTREGA"    VARCHAR2(10),
    "MODELO_DE_ENTREGA"  VARCHAR2(20),
    "AD_TIPCOM"          VARCHAR2(15),

    "VLRNOTA"            FLOAT(126),
    "VLRFRETE"           FLOAT(126),
    "PESOBRUTO"          FLOAT(126),
    "QTDVOL"             NUMBER(10,0),
    "KMRODADO"           NUMBER,
    "QTDENTREGAS"        NUMBER(10,0),
    "QTDENTREGASFIN"     NUMBER(10,0),

    "DTENTSAI"           DATE,
    "DT_RETORNO"         DATE
);