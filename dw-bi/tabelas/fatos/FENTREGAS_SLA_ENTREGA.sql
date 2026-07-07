-- ============================================================
-- Tabela: FENTREGAS_SLA_ENTREGA
-- Schema: DW_BI
-- Papel: Fato de SLA de entrega — cruza prazo previsto x data
--        real de entrega por nota, com status resultante
-- ============================================================

CREATE TABLE "DW_BI"."FENTREGAS_SLA_ENTREGA" (

    "NUNOTA"         NUMBER(10,0),
    "NUMNOTA"        NUMBER(10,0),
    "CODEMP"         NUMBER(5,0),
    "CODCENCUS"      NUMBER(10,0),

    "CODPARC"        NUMBER(10,0),
    "CODPARCTRANSP"  NUMBER(10,0),
    "CODREG"         NUMBER(10,0),
    "CODVEICULO"     NUMBER(10,0),

    "CIF_FOB"        VARCHAR2(1),
    "AD_TIPENTREGA"  VARCHAR2(10),
    "TIPO"           VARCHAR2(45),

    "DTNEG"          DATE,
    "DTFATUR"        DATE,
    "PRAZO_ENTREGA"  DATE,
    "DATA_ENTREGA"   DATE,
    "STATUS_ENTREGA" VARCHAR2(45)
);