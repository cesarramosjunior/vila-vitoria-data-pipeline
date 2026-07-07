-- ============================================================
-- Tabela: DCLIENTE
-- Schema: DW_BI
-- Papel: Dimensão de clientes para o módulo de SAC — dados
--        cadastrais e de endereço, com CODPARC como chave
--        primária
-- ============================================================

CREATE TABLE "DW_BI"."DCLIENTE_SAC" (

    "CODPARC"        NUMBER(10,0) NOT NULL ENABLE,
    "PARCEIRO"       VARCHAR2(100),
    "RAZAOSOCIAL"    VARCHAR2(100),

    "TIPO_ENDERECO"  VARCHAR2(8),
    "NOME_ENDERECO"