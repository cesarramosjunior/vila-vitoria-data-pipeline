# Vila Vitória — Data Pipeline & Analytics

> Pipeline de dados ponta a ponta: do ERP de produção a dois Data Warehouses dedicados — um para dashboards de BI (Power BI) e outro exclusivo para ferramentas e agentes de IA.

**Português** | [English](#english-version)

## Sumário

- [Contexto e problema](#contexto-e-problema)
- [Resultados e impacto](#resultados-e-impacto)
- [Arquitetura](#arquitetura)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Camada 1 — Oracle Staging](#camada-1--oracle-staging)
- [Camada 2 — DW BI](#camada-2--dw-bi)
- [Camada 3 — DW IA](#camada-3--dw-ia)
- [Camada 4 — Power BI](#camada-4--power-bi)
- [Decisões técnicas e troubleshooting](#decisões-técnicas-e-troubleshooting)
- [Stack tecnológica](#stack-tecnológica)
- [English version](#english-version)

---

## Contexto e problema

Antes deste projeto, o Grupo Vila Vitória não tinha nenhuma estrutura de Analytics profissional nem engenharia de dados sólida. Não existia um ambiente moderno capaz de sustentar dashboards e visualizações automatizadas com escalabilidade — e, principalmente, não havia um ambiente de dados propício para soluções de Inteligência Artificial, num momento em que IA vem crescendo rapidamente e deixar de investir nisso significava ficar para trás em relação à concorrência.

O único recurso existente era o banco de produção ligado ao ERP. Era nele que se fazia **tudo**: toda a operação do ecossistema da empresa e, por cima disso, algumas análises pontuais sem critério ou boas práticas de engenharia. Quando existia alguma análise em Excel ou outra ferramenta, o processo era exportação manual e diária direto do ERP — sem automação, sem versionamento, sem padronização.

Este projeto nasceu para resolver isso: construir uma camada de Staging, dois Data Warehouses com propósitos distintos (BI tradicional e IA), automação de ponta a ponta e dashboards confiáveis — tudo a partir do zero.

## Resultados e impacto

Com indicadores confiáveis e dashboards automatizados, passou a ser possível medir resultados de forma rápida e mensal — o que viabilizou inclusive uma política de premiação por resultados atingidos para os funcionários, aumentando a produtividade da empresa.

- **-8%** no tempo de carregamento (comparativo 2025 vs 2024)
- **-20%** no valor do estoque médio (YoY 2025 vs 2024)
- Viabilização de **agentes de IA** nos times de Compras e Comercial (desenvolvidos por consultoria externa), algo que só foi possível graças à existência de um **Data Warehouse de IA exclusivo** — isolado dos schemas de produção e sem necessidade de conectar a IA a bancos internos, o que poderia comprometer a segurança dos dados da empresa

## Arquitetura

```mermaid
flowchart TB
    subgraph PROD[" 🏭 PRODUÇÃO "]
        direction LR
        ERP[["ERP Sankhya"]]
        WMS[["WMS — Logística"]]
    end

    subgraph STAGING[" 📦 ORACLE STAGING "]
        direction TB
        PROCS["Procedures<br/>full / incremental"]
        TABS["Tabelas<br/>16 documentadas"]
        VIEWS["Views de exposição"]
        PROCS --> TABS --> VIEWS
    end

    N8N{{"⚙️ n8n<br/>orquestração 08h"}}

    subgraph DWBI[" 🏢 DW BI — ORACLE "]
        direction LR
        DIM_BI["Dimensões"]
        FAT_BI["Fatos"]
    end

    subgraph DWIA[" 🤖 DW IA — SUPABASE "]
        direction TB
        PY["15 scripts Python<br/>oracledb + dotenv"]
        SUPA[["PostgreSQL<br/>schema dw_ia"]]
        PY --> SUPA
    end

    subgraph CONSUMO[" 📊 CONSUMO "]
        direction LR
        PBI["Power BI<br/>5 dashboards"]
        AGENTES["Agentes de IA<br/>Compras & Comercial"]
    end

    ERP -->|dblink| PROCS
    WMS -->|dblink| PROCS

    VIEWS -->|procedures| DIM_BI
    VIEWS -->|procedures| FAT_BI
    VIEWS -.lido via.-> PY

    N8N -.dispara.-> PY

    DIM_BI --> PBI
    FAT_BI --> PBI
    SUPA --> AGENTES

    classDef prod fill:#5f6368,color:#ffffff,stroke:#202124,stroke-width:2px
    classDef staging fill:#1a73e8,color:#ffffff,stroke:#174ea6,stroke-width:2px
    classDef dwbi fill:#e37400,color:#ffffff,stroke:#8a4a00,stroke-width:2px
    classDef dwia fill:#1e8e3e,color:#ffffff,stroke:#0d652d,stroke-width:2px
    classDef consumo fill:#d93025,color:#ffffff,stroke:#a50e0e,stroke-width:2px
    classDef orquestra fill:#8430ce,color:#ffffff,stroke:#5b1a94,stroke-width:2px

    class ERP,WMS prod
    class PROCS,TABS,VIEWS staging
    class DIM_BI,FAT_BI dwbi
    class PY,SUPA dwia
    class PBI,AGENTES consumo
    class N8N orquestra

    style PROD fill:#f1f3f4,stroke:#5f6368,color:#202124
    style STAGING fill:#e8f0fe,stroke:#1a73e8,color:#174ea6
    style DWBI fill:#fef7e0,stroke:#e37400,color:#8a4a00
    style DWIA fill:#e6f4ea,stroke:#1e8e3e,color:#0d652d
    style CONSUMO fill:#fce8e6,stroke:#d93025,color:#a50e0e
```

> Versão estática (SVG) também disponível em [`docs/arquitetura.svg`](docs/arquitetura.svg).

O pipeline segue quatro camadas:

1. **Produção → Staging (Oracle)**: procedures (full e incremental) trazem dados do ERP de produção e do WMS via `dblink` para um schema de staging isolado.
2. **Staging → DW BI (Oracle)**: procedures adicionais populam um modelo dimensional (dimensões e fatos) consumido diretamente pelo Power BI.
3. **Staging → DW IA (Supabase/PostgreSQL)**: 15 scripts Python leem as views de staging via Oracle e cadastram os dados no Supabase, orquestrados diariamente às 8h por um fluxo n8n.
4. **Consumo**: Power BI para dashboards operacionais; agentes de IA (times de Compras e Comercial) consumindo exclusivamente o DW de IA, isolado do restante do ambiente.

## Estrutura do repositório

```
vila-vitoria-data-pipeline/
├── oracle-staging/          # Camada de staging (Oracle)
│   ├── tabelas/              # CREATE TABLE das tabelas de staging
│   ├── procedures/
│   │   ├── carga_full/       # TRUNCATE + INSERT
│   │   ├── carga_incremental/# MERGE / upsert
│   │   └── orquestracao/     # Procedures "mãe"
│   └── views/                 # Views de exposição do staging
├── dw-bi/                    # Data Warehouse de BI (Oracle)
│   ├── tabelas/
│   │   ├── dimensoes/
│   │   └── fatos/
│   └── procedures/
│       ├── carga_full/
│       ├── carga_incremental/
│       └── orquestracao/
├── dw-ia/                    # Data Warehouse de IA (Python + Supabase)
│   ├── .env.example           # Variáveis de ambiente necessárias
│   ├── carga_completa.py      # Orquestrador principal (chamado pelo n8n)
│   ├── carga_*.py             # 15 scripts de carga individual
│   ├── tabelas/                # CREATE TABLE das tabelas do Supabase
│   │   ├── dimensoes/
│   │   └── fatos/
│   └── n8n/
│       └── fluxo_carga_dwia.json
├── powerbi/                  # Dashboards (vídeo demo + modelo semântico)
│   ├── Custo_de_Frete/
│   ├── Dashboard_Comercial/
│   ├── Dashboard_Ocorrências/
│   ├── KPIs_Estoque/
│   └── People_Analytics/
├── docs/                      # Documentação de apoio
└── .gitignore
```

## Camada 1 — Oracle Staging

Ambiente robusto com dezenas de tabelas, procedures e views — este repositório documenta uma amostra curada e representativa: 16 tabelas, um conjunto de procedures full/incremental (incluindo as procedures orquestradoras completas com ~60 objetos, para refletir a escala real do ambiente) e as views que alimentam diretamente o DW de IA.

**Estratégias de carga:**
- **Full** — `TRUNCATE` + `INSERT`, usada quando o volume permite reprocessamento completo
- **Incremental** — `MERGE` (upsert), usada em tabelas volumosas ou de alta frequência de atualização, com tratamento de exclusões via `DELETE ... WHERE NOT EXISTS`

## Camada 2 — DW BI

Modelo dimensional clássico (dimensões e fatos), populado a partir das views de staging, cobrindo os módulos de custo de frete, SLA de entrega, SLA de requisição, SAC, produtividade operacional e auditoria de trocas. Consumido diretamente pelo Power BI.

## Camada 3 — DW IA

15 scripts Python independentes (mais um orquestrador `carga_completa.py`) que leem as views de staging via Oracle e escrevem no schema `dw_ia` do Supabase (PostgreSQL). Principais decisões técnicas:

- **Credenciais via `.env`**: nenhuma credencial hardcoded — tudo lido via `python-dotenv`, com `.env` no `.gitignore` e `.env.example` documentando as variáveis necessárias.
- **Tratamento de nulos e tipos**: sem `NOT NULL` nas tabelas de destino (o schema de origem no ERP já é permissivo), com tratamento explícito de `NaT`/`NaN` antes da carga (`df.replace({pd.NaT: None, np.nan: None})`) e remoção de colunas duplicadas (`df.loc[:, ~df.columns.duplicated()]`).
- **Conexão via Session Pooler**: o Supabase foi conectado via *Session Pooler* (IPv4) em vez de conexão direta, contornando limitação de rede corporativa sem suporte a IPv6.
- **Orquestração via n8n**, disparada diariamente às 8h, com notificação por e-mail de sucesso/erro.

## Camada 4 — Power BI

Cinco dashboards documentados com vídeo demonstrativo e modelo semântico completo (tabelas, relacionamentos e medidas DAX extraídas via DMV do modelo tabular):

| Dashboard | Foco |
|---|---|
| Custo de Frete | Análise de custo logístico por ordem de carga, região e transportadora |
| Dashboard Comercial | Indicadores de vendas |
| Dashboard de Ocorrências | SAC — ocorrências e SLA de atendimento |
| KPIs de Estoque | Giro, autonomia, entradas/saídas, auditoria de trocas |
| People Analytics | Produtividade operacional por colaborador/turno |

## Decisões técnicas e troubleshooting

Uma seleção dos problemas reais enfrentados durante o desenvolvimento, e como foram resolvidos:

**n8n 2.0 desabilitou o node "Execute Command"** — a automação original dependia de rodar o `.bat` de carga diretamente pelo n8n. Com a atualização, esse node deixou de estar disponível sem acesso administrativo à instância. A solução foi construir um microserviço HTTP em Python, registrado como serviço Windows via NSSM, que o n8n passou a acionar via `HTTP Request` — o fluxo dispara a carga, aguarda o resultado e envia e-mail de sucesso ou erro.

**Duplicidade em paginação com `ROWNUM`** — durante testes de carga incremental, identificou-se duplicidade real de registros ao paginar resultados grandes com `ROWNUM` puro. A correção envolveu adotar `ROW_NUMBER() OVER (...)` para paginação determinística.

**IPv4 vs IPv6 no Supabase** — a rede corporativa não tinha suporte a IPv6, e a conexão direta padrão do Supabase depende dele. A solução foi usar o *Session Pooler* do Supabase, que opera em IPv4.

**Isolamento do DW de IA** — ao planejar os agentes de IA para os times de Compras e Comercial, a decisão de criar um schema/banco exclusivo (em vez de conectar a IA a schemas de produção ou ao DW BI existente) foi deliberada: evita exposição de dados de outros domínios e não compromete a segurança do ambiente de produção.

📄 Versão detalhada, com contexto e raciocínio completo de cada decisão: [`docs/decisoes-tecnicas.md`](docs/decisoes-tecnicas.md)

> Consultando o código do `oracle-staging/`? As tabelas do ERP seguem uma nomenclatura própria (`TGFCAB`, `TGFITE`, `TGFPAR`...) — veja o [`docs/glossario.md`](docs/glossario.md) para referência rápida.

## Stack tecnológica

| Camada | Tecnologia |
|---|---|
| Banco de produção | Oracle Database |
| Staging | Oracle Database (schema dedicado) |
| DW BI | Oracle Database (modelo dimensional) |
| DW IA | Supabase (PostgreSQL) |
| Linguagem de carga | Python (`oracledb`, `psycopg2`, `pandas`, `python-dotenv`) |
| Orquestração | n8n + microserviço HTTP em Python (Windows Service via NSSM) |
| Visualização | Power BI (DAX) |
| Automação de sistema | Windows Task/Service, `.bat` |

---

## English version

> End-to-end data pipeline: from the production ERP to two dedicated Data Warehouses — one for BI dashboards (Power BI) and another exclusively for AI tools and agents.

### Context and problem

Before this project, the company had no professional Analytics infrastructure and no solid data engineering foundation. There was no modern environment capable of sustaining automated, scalable dashboards — and, critically, no data environment suited for AI solutions, at a time when falling behind on AI adoption risked leaving the company behind its competitors.

The only existing resource was the production database tied to the ERP, which handled the entire operational ecosystem of the company. On top of that, a handful of ad-hoc analyses were done without engineering rigor — any Excel or BI-tool analysis relied on manual, daily exports straight from the ERP, with no automation, versioning, or standardization.

This project was built to solve that: a staging layer, two purpose-built Data Warehouses (traditional BI and AI), end-to-end automation, and reliable dashboards — all from scratch.

### Results and impact

Reliable indicators and automated dashboards made it possible to measure results quickly and monthly — enabling a results-based incentive policy for employees and increasing overall productivity.

- **-8%** in loading time (2025 vs 2024)
- **-20%** in average inventory value (YoY 2025 vs 2024)
- Enabled **AI agents** for the Purchasing and Sales teams (built by an external consultancy), only possible because of a **dedicated AI Data Warehouse** — isolated from production schemas, without connecting AI directly to internal databases and risking data security

### Architecture

See the architecture diagram above — it's language-independent.

### Repository structure, layers, and technical decisions

See the Portuguese sections above for full detail on each layer (Oracle Staging, DW BI, DW IA, Power BI) and the technical troubleshooting notes (n8n automation workaround, `ROWNUM` pagination bug, IPv4/IPv6 Supabase connectivity, and the rationale for isolating the AI Data Warehouse).

### Tech stack

| Layer | Technology |
|---|---|
| Production database | Oracle Database |
| Staging | Oracle Database (dedicated schema) |
| BI Data Warehouse | Oracle Database (dimensional model) |
| AI Data Warehouse | Supabase (PostgreSQL) |
| Load language | Python (`oracledb`, `psycopg2`, `pandas`, `python-dotenv`) |
| Orchestration | n8n + Python HTTP microservice (Windows Service via NSSM) |
| Visualization | Power BI (DAX) |
| System automation | Windows Task/Service, `.bat` |
