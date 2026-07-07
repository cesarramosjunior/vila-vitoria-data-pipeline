-- ============================================================
-- Tabela: DVENDEDOR
-- Schema: DW_BI
-- Papel: Dimensão de vendedor — apelido, centro de custo padrão
--        e equipe comercial
-- ============================================================

CREATE TABLE "DW_BI"."DVENDEDOR_COMERCIAL" (

    "CODVEND"       NUMBER(5,0),
    "APELIDO"       VARCHAR2(25),
    "CODCENCUSPAD"  NUMBER(10,0),
    "EQUIPE"        VARCHAR2(25)
);