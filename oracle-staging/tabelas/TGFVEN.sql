-- ============================================================
-- Tabela: TGFVEN
-- Schema: BI_ST (Oracle Staging)
-- Papel: Cadastro de vendedores
-- ============================================================

CREATE TABLE "BI_ST"."TGFVEN" (

    "CODVEND"          NUMBER(5,0),
    "APELIDO"          VARCHAR2(25),
    "TIPVEND"          VARCHAR2(1),
    "CODGER"           NUMBER(5,0),
    "CODCENCUSPAD"     NUMBER(10,0),
    "AD_TIPOVENDEDOR"  VARCHAR2(10),
    "ATIVO"            VARCHAR2(1)
);