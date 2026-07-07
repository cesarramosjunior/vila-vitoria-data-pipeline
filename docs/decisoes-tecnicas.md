# Decisões técnicas e troubleshooting

Este documento aprofunda os problemas reais enfrentados durante o desenvolvimento do pipeline e o raciocínio por trás de cada solução — o "porquê", não só o "o quê".

---

## 1. n8n 2.0 desabilitou o node "Execute Command"

**Contexto**: a automação da carga diária dependia originalmente de um node `Execute Command` no n8n, que rodava o `.bat` de carga (`rodar_carga.bat`) diretamente no servidor Windows.

**Problema**: com a atualização para o n8n 2.0, esse node deixou de estar disponível na instância sem acesso administrativo para reabilitá-lo — uma limitação de segurança da nova versão, não um bug.

**Solução**: em vez de depender de um node que a plataforma podia restringir a qualquer momento, a automação foi desacoplada do n8n. Foi construído um **microserviço HTTP em Python**, registrado como **serviço do Windows via NSSM** (Non-Sucking Service Manager), rodando de forma persistente no servidor. O n8n passou a se comunicar com esse serviço via `HTTP Request`:

1. `Schedule Trigger` dispara às 08h
2. `HTTP Request (POST /rodar-carga)` aciona o microserviço, que executa o `.bat` internamente
3. `Wait` aguarda alguns minutos
4. `HTTP Request (GET /resultado)` consulta o status da execução
5. `IF` verifica sucesso ou erro
6. E-mail é disparado com o resultado (sucesso ou detalhes do erro)

**Por que essa solução, e não outras**: dá independência da camada de automação (n8n) em relação a mudanças de política da própria ferramenta. Se o n8n mudar de novo, só a integração HTTP precisa ser revisada — a lógica de carga continua intocada.

---

## 2. Duplicidade em paginação com `ROWNUM`

**Contexto**: durante testes de carga incremental em tabelas volumosas, surgiu duplicidade de registros entre execuções.

**Problema**: a paginação usava `ROWNUM` puro do Oracle, que não garante ordenação determinística entre execuções — especialmente quando a query de origem não tem um `ORDER BY` explícito e estável. Isso pode causar tanto duplicidade quanto perda de registros ao paginar resultados grandes.

**Solução**: substituição por `ROW_NUMBER() OVER (ORDER BY <chave estável>)`, que garante que cada linha receba um número de sequência consistente entre execuções, eliminando a duplicidade.

---

## 3. IPv4 vs IPv6 na conexão com o Supabase

**Contexto**: ao configurar a conexão Python → Supabase (PostgreSQL), a conexão direta padrão do Supabase falhava intermitentemente.

**Problema**: a rede corporativa não tinha suporte a IPv6, e a string de conexão direta padrão do Supabase depende dele por padrão.

**Solução**: uso do **Session Pooler** do Supabase (`aws-1-sa-east-1.pooler.supabase.com`), que opera em IPv4 e é compatível com a infraestrutura de rede existente, sem exigir mudança na rede da empresa.

---

## 4. Isolamento do DW de IA

**Contexto**: ao planejar a viabilização de agentes de IA para os times de Compras e Comercial (desenvolvidos por consultoria externa), era necessário decidir onde e como esses agentes acessariam os dados da empresa.

**Problema**: conectar a IA diretamente a schemas de produção, ou mesmo ao DW BI já existente, exporia dados de domínios não relacionados ao escopo dos agentes e aumentaria a superfície de risco de segurança — qualquer credencial ou vulnerabilidade no lado da IA poderia comprometer dados sensíveis de outras áreas do negócio.

**Solução**: criação de um **Data Warehouse dedicado e isolado** (`dw_ia`, no Supabase), populado apenas com o subconjunto de dados especificamente necessário para os agentes de Compras e Comercial. A IA nunca se conecta a bancos internos ou de produção — todo o acesso é mediado por esse schema controlado.

**Por que isso importa**: essa decisão foi o que tornou os agentes de IA viáveis de forma segura. Sem essa camada isolada, a consultoria externa teria que negociar acesso direto a sistemas internos críticos — algo que a empresa não estava disposta a autorizar.

---

## 5. Credenciais e configuração

**Contexto**: os 15 scripts de carga do DW de IA originalmente tinham credenciais (usuário, senha, host) hardcoded diretamente no código-fonte.

**Problema**: isso impedia a publicação do código em qualquer repositório (mesmo privado) sem risco de vazamento, e dificultava a rotação de credenciais (exigia editar e reimplantar código para trocar uma senha).

**Solução**: migração para variáveis de ambiente via `python-dotenv`, com um arquivo `.env` (nunca versionado, protegido por `.gitignore`) e um `.env.example` documentando as variáveis necessárias sem expor valores reais. A conversão de tipos (`int(os.getenv("ORA_PORT"))`) foi necessária porque toda variável lida do `.env` chega como string, independentemente do valor original.

---

## 6. Estratégia de carga: full vs incremental

**Contexto**: com dezenas de tabelas de tamanhos e frequências de atualização muito diferentes, uma única estratégia de carga não atendia bem todos os casos.

**Decisão**: tabelas menores ou que aceitam reprocessamento completo sem custo relevante usam **carga full** (`TRUNCATE` + `INSERT`) — mais simples de implementar e depurar. Tabelas volumosas ou de alta frequência de atualização usam **carga incremental** via `MERGE` (upsert), com tratamento explícito de exclusões via `DELETE ... WHERE NOT EXISTS` quando a sincronização bidirecional (inserção, atualização e remoção) é necessária.

**Critério prático usado**: volume de dados, criticidade de performance da janela de carga, e se a origem permite identificar de forma confiável o que mudou desde a última execução (via campo de data de alteração, por exemplo).
