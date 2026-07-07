-- ============================================================
-- Tabela: TGFPAR
-- Schema: BI_ST (Oracle Staging)
-- Papel: Cadastro de parceiros (clientes, fornecedores, transportadoras)
-- ============================================================

CREATE TABLE "BI_ST"."TGFPAR" (

    -- Identificação
    "CODPARC"        NUMBER(10,0),
    "NOMEPARC"       VARCHAR2(100),
    "RAZAOSOCIAL"    VARCHAR2(100),
    "CNPJ_CPF"       VARCHAR2(14),
    "TIPPESSOA"      VARCHAR2(1),

    -- Classificação do parceiro
    "CLIENTE"        VARCHAR2(1),
    "FORNECEDOR"     VARCHAR2(1),
    "TRANSPORTADORA" VARCHAR2(1),
    "CODTIPPARC"     NUMBER(10,0),
    "ATIVO"          VARCHAR2(1),

    -- Matriz / filial
    "CODPARCMATRIZ"  NUMBER(10,0),
    "AD_MATRIZ"      VARCHAR2(15),

    -- Endereço
    "CODEND"         NUMBER(10,0),
    "NUMEND"         VARCHAR2(6),
    "CODBAI"         NUMBER(5,0),
    "CODCID"         NUMBER(5,0),
    "CEP"            VARCHAR2(8),
    "CODREG"         NUMBER(10,0)
);