# Glossário — tabelas do ERP

As tabelas do ERP (Sankhya) seguem uma convenção de nomenclatura própria, pouco intuitiva para quem não teve contato prévio com o sistema. Este glossário cobre as tabelas documentadas em `oracle-staging/tabelas/`, para facilitar a leitura do código sem precisar consultar a documentação do fornecedor.

| Tabela | Significado | Conteúdo |
|---|---|---|
| `TGFCAB` | **T**abela **G**estão **F**inanceira — **CAB**eçalho | Cabeçalho de notas/movimentações (vendas, compras, transferências) |
| `TGFITE` | Gestão Financeira — **ITE**ns | Itens de cada nota (produtos, quantidades, valores por item) |
| `TGFPAR` | Gestão Financeira — **PAR**ceiros | Cadastro de parceiros (clientes, fornecedores, transportadoras) |
| `TGFPRO` | Gestão Financeira — **PRO**dutos | Cadastro de produtos |
| `TGFVEN` | Gestão Financeira — **VEN**dedores | Cadastro de vendedores |
| `TGFVEI` | Gestão Financeira — **VEI**culos | Cadastro de veículos (frota própria/terceirizada) |
| `TGFORD` | Gestão Financeira — **ORD**ens (de carga) | Ordens de carga/entrega (logística de transporte) |
| `TGFFIN` | Gestão Financeira — **FIN**anceiro | Títulos financeiros (a pagar/receber) vinculados às notas |
| `TGFCUS` | Gestão Financeira — **CUS**to | Custos de produto (médio, com/sem ICMS, reposição, gerencial) |
| `TGFCTE` | Gestão Financeira — **C**on**T**ag**E**m (estoque) | Contagem de estoque por produto/local (inventário físico) |
| `TGFCPL` | Gestão Financeira — **C**om**PL**emento | Complemento de endereço de entrega do parceiro |
| `TDDOPC` | **T**abela **D**e **D**omínio — **OPC**ão | Tabela de domínio (valores possíveis para campos parametrizáveis) |
| `V_DADOS_TAREFAS` | View de dados de tarefas | Registro de tarefas/produção por colaborador (WMS) |
| `WMS_COLABORADORES` | WMS — colaboradores | Cadastro de colaboradores do armazém |
| `WMS_ITENS_LOGISTICAS` | WMS — itens logísticos | Cadastro de itens/produtos para controle logístico |
| `WMS_TAREFAS` | WMS — tarefas | Cadastro de tipos de tarefa |

## Prefixos comuns

| Prefixo | Significado |
|---|---|
| `TGF` | **T**abela **G**estão **F**inanceira — módulo comercial/financeiro do ERP |
| `TSI` | **T**abela **S**istema — módulo de configurações gerais (regiões, cidades, usuários) |
| `TDD` | **T**abela **D**e **D**omínio — valores parametrizáveis |
| `AD_` | Campo ou tabela **AD**icional — customização específica implementada para a empresa, não nativa do ERP |
| `WMS_` | Tabelas do sistema de gestão de armazém (Warehouse Management System), separado do ERP principal |

## Convenção de nomenclatura de colunas mais frequentes

| Coluna | Significado |
|---|---|
| `NUNOTA` | Número único da nota (chave interna, diferente do número fiscal) |
| `NUMNOTA` | Número da nota fiscal (visível ao cliente) |
| `CODPARC` | Código do parceiro (cliente/fornecedor/transportadora) |
| `CODPROD` | Código do produto |
| `CODEMP` | Código da empresa (para operações multi-empresa) |
| `CODCENCUS` | Código do centro de custo |
| `DTMOV` | Data do movimento |
| `DTNEG` | Data de negociação |
| `TIPMOV` | Tipo de movimento (V = venda, E = entrada, etc.) |
| `CODTIPOPER` | Código do tipo de operação |
