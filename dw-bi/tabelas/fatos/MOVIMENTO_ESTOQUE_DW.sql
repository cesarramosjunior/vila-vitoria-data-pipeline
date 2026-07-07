-- ============================================================
-- Tabela: MOVIMENTO_ESTOQUE_DW
-- Schema: DW_BI
-- Papel: Fato de movimento de estoque — versão consolidada com
--        chave primária própria (ID_MOVIMENTO) e restrição de
--        unicidade por produto/local/data/comprador
-- ============================================================

CREATE TABLE "DW_BI"."MOVIMENTO_ESTOQUE_DW" (

    "ID_MOVIMENTO"          NUMBER NOT NULL ENABLE,

    "CODPROD"               NUMBER(10,0),
    "COD_COMPRADOR"         NUMBER(5,0),
    "CODLOCAL"              NUMBER(5,0),

    "DTCONTAGEM"            DATE,

    "QTD_ESTOQUE_BRUTO"     FLOAT(126),
    "QTD_ESTOQUE_LIQUIDO"   FLOAT(126),
    "CUSMEDICM"             FLOAT(126),
    "VLR_ESTOQUE_BRUTO"     FLOAT(126),

    CONSTRAINT "PK_MOV_ESTOQUE" PRIMARY KEY ("ID_MOVIMENTO"),

    CONSTRAINT "UK_MOV_ESTOQUE_NAT" UNIQUE ("CODPROD", "CODLOCAL", "DTCONTAGEM", "COD_COMPRADOR")
);