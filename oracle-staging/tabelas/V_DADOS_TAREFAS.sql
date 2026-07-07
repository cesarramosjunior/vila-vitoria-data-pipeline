-- ============================================================
-- Tabela: V_DADOS_TAREFAS
-- Schema: BI_ST (Oracle Staging)
-- Papel: Registro de tarefas/produção por colaborador (início/fim,
--        quantidades embaladas e caixas por pedido)
-- ============================================================

CREATE TABLE "BI_ST"."V_DADOS_TAREFAS" (

    "COD_COLAB"           NUMBER(10,0),
    "NUM_PEDIDO"          NUMBER(20,0),
    "CODITEM"             NUMBER(10,0),
    "TAREFAS_COD_TAREFA"  NUMBER(10,0),
    "QTD_EMBALAGEM"       NUMBER(20,0),
    "QTD_CAIXAS"          NUMBER(20,0),
    "INICIO"              DATE,
    "FIM"                 DATE
);