# Modelo de Dados — People Analytics (Power BI)

Documentação técnica do modelo semântico deste projeto: tabelas, relacionamentos e medidas DAX, extraídas diretamente do `.pbix` via DMVs do modelo tabular.

> **Nota:** ao contrário dos demais projetos desta série, este modelo não utiliza pastas de exibição (display folders) para organizar as medidas — todas ficam em uma única lista plana na tabela `Medidas`. Os agrupamentos abaixo (Movimentação de Pessoal, Remuneração, Banco de Horas, etc.) foram inferidos a partir do nome de cada medida apenas para facilitar a leitura deste documento; não refletem uma estrutura definida no `.pbix` original.

## Tabelas do modelo

| Tabela | Tipo | Colunas | Origem |
|---|---|---|---|
| `F_EMPREGADOS_GERAL` | Fato | 20 | Oracle (ERP) |
| `F_EMPREGADOS_ATIVOS` | Fato | 15 | Oracle (ERP) |
| `F_EMPREGADOS_DEMITIDOS` | Fato | 19 | Oracle (ERP) |
| `F_PROMOCOES` | Fato | 9 | Oracle (ERP) |
| `F_BENEFICIOS` | Fato | 16 | Oracle (ERP) |
| `F_COMPLEMENTO` | Fato | 16 | Oracle (ERP) |
| `F_DESCONTOS_PROVENTOS` | Fato | 14 | Oracle (ERP) |
| `F_BANCO_HORAS` | Fato | 13 | Oracle (ERP) |
| `D_CALENDARIO` | Dimensão | 10 | Power Query (calculada) |
| `D_EMPREGADOS` | Dimensão | 20 | Oracle (ERP) |
| `D_CARGOS` | Dimensão | 6 | Oracle (ERP) |
| `D_CENTRO_CUSTO` | Dimensão | 6 | Oracle (ERP) |
| `D_EVENTOS` | Dimensão | 6 | Oracle (ERP) |
| `D_FILIAIS` | Dimensão | 5 | Oracle (ERP) |
| `D_EMPRESAS` | Dimensão | 4 | Oracle (ERP) |
| `D_TIPO_CONTRIB` | Dimensão | 2 | Oracle (ERP) |
| `_Cargo_CentroDeCusto` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Empresa_Cargo` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Hist_Custos` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Horas_Extras_Banco` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Prov_Desc_2` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Variáveis_Custos` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Hist_Barra_1` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Hist_Barra_2` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Hist_Linha` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Parâmetros` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Etapas` | Field parameter / auxiliar de visual | 2 | Criada no modelo |

## Relacionamentos

| De | Coluna | Cardinalidade | Para | Coluna | Ativo | Filtro |
|---|---|---|---|---|---|---|
| `D_CALENDARIO` | DATA | *:1 | `LocalDateTable_b9810ad8-3d36-4e74-b529-53af3c3d66fe` | Date | Sim | Único |
| `D_EMPREGADOS` | DATA_ADMISSAO | *:1 | `LocalDateTable_32bd9f81-2124-4ba9-a40b-e084a4b1e3ea` | Date | Sim | Único |
| `D_EMPREGADOS` | DATA_DEMISSAO | *:1 | `LocalDateTable_18573fc7-069b-4322-a787-8976501ad505` | Date | Sim | Único |
| `F_BANCO_HORAS` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_BANCO_HORAS` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_BANCO_HORAS` | Data_Periodo_Final | *:1 | `D_CALENDARIO` | DATA | Sim | Único |
| `F_BANCO_HORAS` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_BANCO_HORAS` | ID_EMP | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_BANCO_HORAS` | ID_EMPREGADO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |
| `F_BENEFICIOS` | Cod Empresa | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_BENEFICIOS` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_BENEFICIOS` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_BENEFICIOS` | COD_FUNCIONARIO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |
| `F_BENEFICIOS` | Competência | *:1 | `D_CALENDARIO` | DATA | Sim | Único |
| `F_BENEFICIOS` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_COMPLEMENTO` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_COMPLEMENTO` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_COMPLEMENTO` | DATA PGTO | *:1 | `D_CALENDARIO` | DATA | Sim | Único |
| `F_COMPLEMENTO` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_COMPLEMENTO` | ID_EMP | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_COMPLEMENTO` | ID_EMPREGADO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |
| `F_COMPLEMENTO` | MES COMPETENCIA | *:1 | `LocalDateTable_39da089d-2d8c-4b96-8ce9-7174e1d568a2` | Date | Sim | Único |
| `F_COMPLEMENTO` | TIPO_CONTRIB | *:1 | `D_TIPO_CONTRIB` | Cod. Tipo Contrib. | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | COD_EVENTOS_GERAL | *:1 | `D_EVENTOS` | COD_EVENTOS_GERAL | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | CODI_EMP | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | DATA | *:1 | `D_CALENDARIO` | DATA | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | ID_EMPREGADO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |
| `F_DESCONTOS_PROVENTOS` | TIPO_CONTRIB | *:1 | `D_TIPO_CONTRIB` | Cod. Tipo Contrib. | Sim | Único |
| `F_EMPREGADOS_ATIVOS` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_EMPREGADOS_ATIVOS` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_EMPREGADOS_ATIVOS` | DATA_ADMISSAO | *:1 | `D_CALENDARIO` | DATA | Sim | Único |
| `F_EMPREGADOS_ATIVOS` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_EMPREGADOS_ATIVOS` | ID_EMP | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_EMPREGADOS_ATIVOS` | ID_EMPREGADO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |
| `F_EMPREGADOS_DEMITIDOS` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_EMPREGADOS_DEMITIDOS` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_EMPREGADOS_DEMITIDOS` | DATA_ADMISSAO | *:1 | `LocalDateTable_51de5142-18c6-4750-b1bc-da625a4548f5` | Date | Sim | Único |
| `F_EMPREGADOS_DEMITIDOS` | DATA_DEMISSAO | *:1 | `D_CALENDARIO` | DATA | Sim | Único |
| `F_EMPREGADOS_DEMITIDOS` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_EMPREGADOS_DEMITIDOS` | ID_EMP | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_EMPREGADOS_DEMITIDOS` | ID_EMPREGADO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |
| `F_EMPREGADOS_GERAL` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_EMPREGADOS_GERAL` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_EMPREGADOS_GERAL` | DATA_ADMISSAO | *:1 | `LocalDateTable_0ad1f61a-2bc4-4834-b552-d6299586be05` | Date | Sim | Único |
| `F_EMPREGADOS_GERAL` | DATA_DEMISSAO | *:1 | `LocalDateTable_8db447a8-f06e-40a8-bdfa-0f329257c6e7` | Date | Sim | Único |
| `F_EMPREGADOS_GERAL` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_EMPREGADOS_GERAL` | ID_EMP | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_EMPREGADOS_GERAL` | ID_EMPREGADO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |
| `F_PROMOCOES` | COD_CENTRO_CUSTO_GERAL | *:1 | `D_CENTRO_CUSTO` | COD_CEMTRO_CUSTO_GERAL | Sim | Único |
| `F_PROMOCOES` | COD_FILIAL_GERAL | *:1 | `D_FILIAIS` | COD_FILIAL_GERAL | Sim | Único |
| `F_PROMOCOES` | DATA_PROMOCAO | *:1 | `D_CALENDARIO` | DATA | Sim | Único |
| `F_PROMOCOES` | ID_CARGO_GERAL | *:1 | `D_CARGOS` | ID_CARGO_GERAL | Sim | Único |
| `F_PROMOCOES` | ID_EMP | *:1 | `D_EMPRESAS` | COD_EMP | Sim | Único |
| `F_PROMOCOES` | ID_EMPREGADO_GERAL | *:1 | `D_EMPREGADOS` | ID_EMPREGADO_GERAL | Sim | Único |

## Medidas DAX por grupo temático

### Movimentação de Pessoal (11)

**% Admissões** · formato: `0.00%;-0.00%;0.00%`
```dax
% Admissões =
DIVIDE([Qtd Empregados Admitidos], [EmpregadosAtivosNoMes])
```

**% Demissões** · formato: `0.00%;-0.00%;0.00%`
```dax
% Demissões =
DIVIDE([Qtd Empregados Demitidos], [EmpregadosAtivosNoMes])
```

**Admissões Mes Atual** · formato: `0`
```dax
Admissões Mes Atual =
VAR AnoMaximo  = YEAR(TODAY())
VAR MesMaximo = MONTH(TODAY())
VAR AdmissoesMesAtual = 
    CALCULATE(
        [Qtd Empregados Admitidos], 
        FILTER(
            'F_EMPREGADOS_ATIVOS',
                YEAR(F_EMPREGADOS_ATIVOS[DATA_ADMISSAO]) = AnoMaximo &&
                MONTH(F_EMPREGADOS_ATIVOS[DATA_ADMISSAO]) = MesMaximo
        )
    )
RETURN
COALESCE(AdmissoesMesAtual,0)
```

**Admitidos Líquido** · formato: `0`
```dax
Admitidos Líquido =
VAR Mes = MONTH(MAX(D_CALENDARIO[Data]))
VAR Ano = YEAR(MAX(D_CALENDARIO[Data]))
RETURN
CALCULATE(
    DISTINCTCOUNT(F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL]),
    FILTER(
        F_EMPREGADOS_GERAL,
        MONTH(F_EMPREGADOS_GERAL[DATA_ADMISSAO]) = Mes &&
        YEAR(F_EMPREGADOS_GERAL[DATA_ADMISSAO]) = Ano &&
        -- conta apenas a primeira admissão do funcionário no mês
        RANKX(
            FILTER(F_EMPREGADOS_GERAL,
                F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL] = EARLIER(F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL]) &&
                MONTH(F_EMPREGADOS_GERAL[DATA_ADMISSAO]) = Mes &&
                YEAR(F_EMPREGADOS_GERAL[DATA_ADMISSAO]) = Ano
            ),
            F_EMPREGADOS_GERAL[DATA_ADMISSAO],
            ,
            ASC
        ) = 1
    )
)
```

**Demissões Mes Atual** · formato: `#,0`
```dax
Demissões Mes Atual =
VAR AnoMaximo  = YEAR(TODAY())
VAR MesMaximo = MONTH(TODAY())
VAR DemissoesMesAtual = 
    CALCULATE(
        [Qtd Empregados Demitidos], 
        FILTER(
            'F_EMPREGADOS_DEMITIDOS', 
                YEAR(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO]) = AnoMaximo && 
                MONTH(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO]) = MesMaximo 
        )
    )
RETURN
COALESCE(DemissoesMesAtual,0)
```

**EmpregadosAtivosNoMes** · formato: `0`
```dax
EmpregadosAtivosNoMes =
VAR DataMax = TODAY()
VAR UltimoMes = EOMONTH(DataMax, 0)

// Pega a última data do contexto filtrado (pode ser fim de ano ou fim de mês)
VAR DataContexto = MAX(D_CALENDARIO[Data])
VAR UltimaDataAno =
    CALCULATE (
        MAX ( D_CALENDARIO[Data] ),
        ALL ( D_CALENDARIO ),
        VALUES ( D_CALENDARIO[Ano] )
    )
RETURN
IF (
    ISFILTERED(D_CALENDARIO[Mês Abrev]) || ISFILTERED(D_CALENDARIO[Data]),
    -- Caso esteja em um gráfico com contexto de mês
    IF (
        DataContexto <= UltimoMes,
        CALCULATE (
            DISTINCTCOUNT (F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL]),
            F_EMPREGADOS_GERAL[DATA_ADMISSAO] <= DataContexto,
            ISBLANK (F_EMPREGADOS_GERAL[DATA_DEMISSAO]) ||
                F_EMPREGADOS_GERAL[DATA_DEMISSAO] > DataContexto,
            D_CALENDARIO[Data] <= DataMax
        )
    ),
    -- Caso seja um cartão (sem filtro de mês) -> usa última data do ano selecionado
    CALCULATE (
        DISTINCTCOUNT (F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL]),
        F_EMPREGADOS_GERAL[DATA_ADMISSAO] <= UltimaDataAno,
        ISBLANK (F_EMPREGADOS_GERAL[DATA_DEMISSAO]) ||
            F_EMPREGADOS_GERAL[DATA_DEMISSAO] > UltimaDataAno
    )
)
```

**Qtd Empregados Admitidos** · formato: `#,0`
```dax
Qtd Empregados Admitidos =
COALESCE(DISTINCTCOUNT(F_EMPREGADOS_ATIVOS[ID_EMPREGADO]),0)
```

**Qtd Empregados Demitidos** · formato: `#,0`
```dax
Qtd Empregados Demitidos =
COALESCE(DISTINCTCOUNT(F_EMPREGADOS_DEMITIDOS[ID_EMPREGADO]), 0)
```

**Qtd Funcionários com Total Recebido > 0** · formato: `0`
```dax
Qtd Funcionários com Total Recebido > 0 =
CALCULATE(
    COUNT(D_EMPREGADOS[NOMES]),
    FILTER(
        D_EMPREGADOS,
        [TOTAL RECEBIDO] > 0
    )
)
```

**Qtd Funcionários Geral** · formato: `#,0`
```dax
Qtd Funcionários Geral =
DISTINCTCOUNT(F_EMPREGADOS_GERAL[ID_EMPREGADO])
```

**Total de funcionários folha** · formato: `#,0`
```dax
Total de funcionários folha =
DISTINCTCOUNT(F_DESCONTOS_PROVENTOS[ID_EMPREGADO_GERAL])
```

### Turnover & Tenure (7)

**% Turn Over Contexto** · formato: `0.0%;-0.0%;0.0%`
```dax
% Turn Over Contexto =
DIVIDE([Qtd Empregados Demitidos], [EmpregadosAtivosNoMes])



 /*
MEDIDA ANTERIOR:

VAR MaxData = MAX(D_CALENDARIO[Data]) 
VAR MesAnteriorData = EOMONTH(MaxData, -1) 
VAR AnoAtual = YEAR(MaxData)
VAR AnoAnterior = AnoAtual - 1

// --------------------
// VARS Mensais
// --------------------
VAR AdmitidosMes = [Qtd Empregados Admitidos]
VAR DemitidosMes = [Qtd Empregados Demitidos]

VAR FuncMesAnterior =
    CALCULATE(
        DISTINCTCOUNT(F_EMPREGADOS_GERAL[ID_EMPREGADO]),
        F_EMPREGADOS_GERAL[DATA_ADMISSAO] <= MesAnteriorData,
        OR(
            ISBLANK(F_EMPREGADOS_GERAL[DATA_DEMISSAO]),
            F_EMPREGADOS_GERAL[DATA_DEMISSAO] > MesAnteriorData
        )
    )

// --------------------
// VARS Anuais
// --------------------
VAR UltimaDataAnoAnterior =
    CALCULATE(
        MAX(D_CALENDARIO[Data]),
        D_CALENDARIO[Ano] = AnoAnterior
    )

VAR AdmitidosAno = 
    CALCULATE(
        [Qtd Empregados Admitidos],
        D_CALENDARIO[Ano] = AnoAtual
    )

VAR DemitidosAno = 
    CALCULATE(
        [Qtd Empregados Demitidos],
        D_CALENDARIO[Ano] = AnoAtual
    )

VAR FuncAnoAnterior =
    CALCULATE(
        DISTINCTCOUNT(F_EMPREGADOS_GERAL[ID_EMPREGADO]),
        F_EMPREGADOS_GERAL[DATA_ADMISSAO] <= UltimaDataAnoAnterior,
        OR(
            ISBLANK(F_EMPREGADOS_GERAL[DATA_DEMISSAO]),
            F_EMPREGADOS_GERAL[DATA_DEMISSAO] > UltimaDataAnoAnterior
        )
    )

// --------------------
// Cálculos finais
// --------------------
VAR VariacaoMes = DIVIDE((AdmitidosMes + DemitidosMes) / 2, FuncMesAnterior)
VAR VariacaoAno = DIVIDE((AdmitidosAno + DemitidosAno) / 2, FuncAnoAnterior)

RETURN
IF(
    ISFILTERED(D_CALENDARIO[Mês Abrev]) || HASONEVALUE(D_CALENDARIO[Mês Abrev]),
    VariacaoMes,
    VariacaoAno
)
*/
```

**% Turn Over Mês Atual** · formato: `0.00%;-0.00%;0.00%`
```dax
% Turn Over Mês Atual =
VAR MaxData = MAX(D_CALENDARIO[Data])              // último dia do mês no contexto
VAR MesAnteriorData = EOMONTH(MaxData, -1)        // último dia do mês anterior

// Admitidos no mês atual
VAR AdmitidosMesAtual = [Admissões Mes Atual]

// Demitidos no mês atual
VAR DemitidosMesAtual = [Demissões Mes Atual]

// Funcionários do mês anterior (descomente quando tabela geral estiver disponível)
/*
VAR FuncMesAnterior =
    CALCULATE(
        DISTINCTCOUNT(F_EMPREGADOS_GERAL[ID_EMPREGADO]),
        FILTER(
            F_EMPREGADOS_GERAL,
            F_EMPREGADOS_GERAL[DataAdmissao] <= MesAnteriorData &&
            (ISBLANK(F_EMPREGADOS_GERAL[DataDemissao]) || F_EMPREGADOS_GERAL[DataDemissao] > MesAnteriorData)
        )
    )
*/

// Para teste enquanto tabela geral não está disponível, use 1
VAR FuncMesAnterior = 1

// Cálculo final do Turnover do mês atual
VAR Variacao = ((AdmitidosMesAtual + DemitidosMesAtual) / 2) / FuncMesAnterior

RETURN
Variacao
```

**% Turnover Anual** · formato: `0.0%;-0.0%;0.0%`
```dax
% Turnover Anual =
VAR AnoSelecionado = MAX(D_CALENDARIO[Ano])
VAR AdmissoesAno =
    CALCULATE (
        [Qtd Empregados Admitidos],
        YEAR ( D_CALENDARIO[Data] ) = AnoSelecionado
    )
VAR DemissoesAno =
    CALCULATE (
        [Qtd Empregados Demitidos],
        YEAR ( D_CALENDARIO[Data] ) = AnoSelecionado
    )
VAR HeadcountMedioAno =
    AVERAGEX (
        VALUES ( D_CALENDARIO[Mês Abrev] ),
        CALCULATE ( [EmpregadosAtivosNoMes] )
    )
RETURN
DIVIDE ( ( AdmissoesAno + DemissoesAno ) / 2, HeadcountMedioAno )
```

**Meta Tenure**
```dax
Meta Tenure =
8.1
```

**Meta Turn Over** · formato: `0.00%;-0.00%;0.00%`
```dax
Meta Turn Over =
0.04
```

**Tempo Médio de Permanência (Tenure Anos)** · formato: `0.0`
```dax
Tempo Médio de Permanência (Tenure Anos) =
ROUND(
    DIVIDE([Tempo Médio de Permanência (Tenure Dias)], 365.25),
    1
)
```

**Tempo Médio de Permanência (Tenure Dias)** · formato: `#,0`
```dax
Tempo Médio de Permanência (Tenure Dias) =
DIVIDE(SUM(F_EMPREGADOS_GERAL[DIAS_ATIVO]), [Qtd Funcionários Geral])
```

### Remuneração e Folha de Pagamento (19)

**ADIANTAMENTO TOTAL** · formato: `#,0.00`
```dax
ADIANTAMENTO TOTAL =
VAR ADIANTAMENTO40 =
    COALESCE(
        CALCULATE(
            SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
            F_DESCONTOS_PROVENTOS[NOMECLATURA_PLANILHA] = "ADIANTAMENTO 40%"
        ),
        0
    )
VAR COMPLEMENTO =
    COALESCE(SUM(F_COMPLEMENTO[VLR PARCELA]), 0)
VAR TOTAL =
    SWITCH(
        TRUE(),
        ADIANTAMENTO40 <> 0 && COMPLEMENTO <> 0, ADIANTAMENTO40 + COMPLEMENTO,
        ADIANTAMENTO40 <> 0, ADIANTAMENTO40,
        COMPLEMENTO <> 0, COMPLEMENTO,
        0
    )
RETURN
    TOTAL
```

**ADIANTAMENTO40** · formato: `#,0.00`
```dax
ADIANTAMENTO40 =
COALESCE(
        CALCULATE(
            SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
            F_DESCONTOS_PROVENTOS[NOMECLATURA_PLANILHA] = "ADIANTAMENTO 40%"
        ),
        0
    )
```

**Benefícios** · formato: `#,0.00`
```dax
Benefícios =
COALESCE([VT] + [VA] + [PL],0)
```

**COMPLEMENTO** · formato: `#,0.00`
```dax
COMPLEMENTO =
COALESCE(SUM(F_COMPLEMENTO[VLR PARCELA]),0)
```

**CUSTO FINAL** · formato: `#,0.00`
```dax
CUSTO FINAL =
[TOTAL RECEBIDO] + [VT] + [VA] + [PL]
```

**DESCONTOS** · formato: `#,0.00`
```dax
DESCONTOS =
COALESCE(CALCULATE(
        SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
        F_DESCONTOS_PROVENTOS[PROV_DESC] = "D"
    ),0)
```

**FGTS**
```dax
FGTS =
CALCULATE(
    SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
    F_DESCONTOS_PROVENTOS[I_EVENTOS] IN {
        "9637", "997", "996", "32", "24", "23", "868", "8881",
        "9638", "8101", "8100", "8099", "8098", "8097", "8096",
        "35", "824", "813", "8143", "8142", "8107", "8106", "8105", "8103", "8102"
    }
)
```

**INSS** · formato: `#,0.00`
```dax
INSS =
CALCULATE(
        SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
        F_DESCONTOS_PROVENTOS[I_EVENTOS] IN  {"998", "989", "843", "826", "821", "812", "836"}
    )
```

**IRRF**
```dax
IRRF =
CALCULATE(
        SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
        F_DESCONTOS_PROVENTOS[I_EVENTOS] = "999"
    )
```

**LÍQUIDO** · formato: `#,0.00`
```dax
LÍQUIDO =
COALESCE([PROVENTOS] - [DESCONTOS],0)
```

**PL** · formato: `#,0.00`
```dax
PL =
COALESCE(SUM(F_BENEFICIOS[PL Saúde]),0)
```

**PROVENTOS** · formato: `#,0.00`
```dax
PROVENTOS =
COALESCE(CALCULATE(
        SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
        F_DESCONTOS_PROVENTOS[PROV_DESC] = "P"
    ),0)
```

**Ranking Custo Salarial** · formato: `0`
```dax
Ranking Custo Salarial =
IF(ISINSCOPE(D_EMPREGADOS[NOMES]),
    RANKX(
        ALL(D_EMPREGADOS[NOMES]),
        [TOTAL RECEBIDO],,DESC)
)
```

**Salário Base**
```dax
Salário Base =
SUM(D_EMPREGADOS[SALARIO_BASE])
```

**Salário Bruto**
```dax
Salário Bruto =
SUM(D_EMPREGADOS[SALARIO_BASE])
```

**SALÁRIOS (Dias Normais)** · formato: `#,0.00`
```dax
SALÁRIOS (Dias Normais) =
COALESCE(CALCULATE(
        SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
        F_DESCONTOS_PROVENTOS[I_EVENTOS] = "8781"
    ),0)
```

**TOTAL RECEBIDO** · formato: `#,0.00`
```dax
TOTAL RECEBIDO =
COALESCE([PROVENTOS], 0) 
- COALESCE([DESCONTOS], 0) 
+ COALESCE([ADIANTAMENTO TOTAL], 0)
```

**VA** · formato: `#,0.00`
```dax
VA =
COALESCE(SUM(F_BENEFICIOS[VA]),0)
```

**VT** · formato: `#,0.00`
```dax
VT =
COALESCE(SUM(F_BENEFICIOS[VT]),0)
```

### Banco de Horas (10)

**CreditoHoras**
```dax
CreditoHoras =
SUM(F_BANCO_HORAS[Credito_Horas])
```

**CreditoHoras_HHMMSS**
```dax
CreditoHoras_HHMMSS =
VAR total = [CreditoHoras]
VAR h = INT(total)
VAR m = INT(MOD(total*60,60))
VAR s = INT(MOD(total*3600,60))
RETURN
FORMAT(h,"0") & ":" & FORMAT(m,"00") & ":" & FORMAT(s,"00")
```

**DebitoHoras**
```dax
DebitoHoras =
SUM(F_BANCO_HORAS[Debito_Horas])
```

**DebitoHoras_HHMMSS**
```dax
DebitoHoras_HHMMSS =
VAR total = [DebitoHoras]
VAR absTotal = ABS(total)
VAR h = INT(absTotal)
VAR m = INT(ROUND(MOD(absTotal*60,60),0))
VAR s = INT(ROUND(MOD(absTotal*3600,60),0))
VAR sign = IF(total<0,"-","")
RETURN
sign & FORMAT(h,"0") & ":" & FORMAT(m,"00") & ":" & FORMAT(s,"00")
```

**HORAS_EXTRAS** · formato: `#,0.00`
```dax
HORAS_EXTRAS =
CALCULATE(
        SUM(F_DESCONTOS_PROVENTOS[VALOR_CAL]),
        D_EVENTOS[IDENTIFICADOR_HE] = "HORAS EXTRAS"
        
    )
```

**Horas50%** · formato: `0.00`
```dax
Horas50% =
SUM(F_BANCO_HORAS[Banco50_Horas])
```

**Horas50%_HHMMSS**
```dax
Horas50%_HHMMSS =
VAR total = [Horas50%]
VAR h = INT(total)
VAR m = INT(MOD(total * 60, 60))
VAR s = ROUND(MOD(total * 3600, 60), 0)
RETURN
FORMAT(h, "0") & ":" & FORMAT(m, "00") & ":" & FORMAT(s, "00")
```

**Total_HorasFinal_HHMMSS**
```dax
Total_HorasFinal_HHMMSS =
VAR total = [TotalHorasFinal]
VAR absTotal = ABS(total)
VAR h = INT(absTotal)
VAR m = INT(ROUND(MOD(absTotal*60,60),0))
VAR s = INT(ROUND(MOD(absTotal*3600,60),0))
VAR sign = IF(total<0,"-","")
RETURN
sign & FORMAT(h,"0") & ":" & FORMAT(m,"00") & ":" & FORMAT(s,"00")
```

**TotalFinalHoras_HHMMSS**
```dax
TotalFinalHoras_HHMMSS =
VAR total = [TotalHorasFinal]
VAR absTotal = ABS(total)
VAR h = INT(absTotal)
VAR m = INT(ROUND(MOD(absTotal*60,60),0))
VAR s = INT(ROUND(MOD(absTotal*3600,60),0))
VAR sign = IF(total<0,"-","")
RETURN
sign & FORMAT(h,"0") & ":" & FORMAT(m,"00") & ":" & FORMAT(s,"00")
```

**TotalHorasFinal**
```dax
TotalHorasFinal =
SUM(F_BANCO_HORAS[Total_Horas])
```

### Promoções (1)

**PROMOCOES** · formato: `#,0`
```dax
PROMOCOES =
COALESCE(COUNTROWS(F_PROMOCOES),0)
```

### Comparativos YoY / MoM (55)

**% MoM ADMISSÕES** · formato: `0%;-0%;0%`
```dax
% MoM ADMISSÕES =
VAR CONTEXTO = [Qtd Empregados Admitidos]
VAR LM =
    CALCULATE(
        [Qtd Empregados Admitidos],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
MOM
```

**% MoM ATIVOS** · formato: `0.00%;-0.00%;0.00%`
```dax
% MoM ATIVOS =
VAR CONTEXTO = [EmpregadosAtivosNoMes]
VAR LM = [Ativos MoM]
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
MOM
```

**% MoM DEMISSÕES**
```dax
% MoM DEMISSÕES =
VAR CONTEXTO = [Qtd Empregados Demitidos]
VAR LM =
    CALCULATE(
        [Qtd Empregados Demitidos],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
MOM
```

**% MoM Horas50%** · formato: `0.00%;-0.00%;0.00%`
```dax
% MoM Horas50% =
VAR CONTEXTO = [Horas50%]
VAR LM =
    CALCULATE(
        [Horas50%],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
MOM
```

**% MoM PROMOCOES**
```dax
% MoM PROMOCOES =
VAR CONTEXTO = [PROMOCOES]
VAR LM =
    CALCULATE(
        [PROMOCOES],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
MOM
```

**% MoM_Atual ADMISSOES** · formato: `0%;-0%;0%`
```dax
% MoM_Atual ADMISSOES =
VAR MesFiltrado = HASONEVALUE(D_CALENDARIO[Mês Abrev])  // verifica se usuário selecionou mês
VAR MoM =
    IF(
        MesFiltrado,
        // Se há filtro, calcula MoM do mês selecionado
        VAR AdmitidosMesSelecionado =
            [Admissões Mes Atual]
        VAR AdmitidosMesAnterior =
            CALCULATE(
                [Qtd Empregados Admitidos],
                PREVIOUSMONTH(D_CALENDARIO[Data])
            )
        RETURN DIVIDE(AdmitidosMesSelecionado - AdmitidosMesAnterior, AdmitidosMesAnterior),
        // Se não há filtro, calcula MoM do mês máximo da base
        VAR MaxData = MAX(F_EMPREGADOS_ATIVOS[DATA_ADMISSAO])
        VAR MesAnteriorData = EOMONTH(MaxData, -1)
        VAR AdmitidosMaxMes = [Admissões Mes Atual]
        VAR AdmitidosMesAnterior =
            CALCULATE(
                [Qtd Empregados Admitidos],
                FILTER(
                    F_EMPREGADOS_ATIVOS,
                    YEAR(F_EMPREGADOS_ATIVOS[DATA_ADMISSAO]) = YEAR(MesAnteriorData) &&
                    MONTH(F_EMPREGADOS_ATIVOS[DATA_ADMISSAO]) = MONTH(MesAnteriorData)
                )
            )
        RETURN DIVIDE(AdmitidosMaxMes - AdmitidosMesAnterior, AdmitidosMesAnterior)
    )
RETURN
MoM
```

**% MoM_Atual DEMISSOES** · formato: `0%;-0%;0%`
```dax
% MoM_Atual DEMISSOES =
VAR MesFiltrado = HASONEVALUE(D_CALENDARIO[Mês Abrev])  // verifica se usuário selecionou mês
VAR MoM =
    IF(
        MesFiltrado,
        // Se há filtro, calcula MoM do mês selecionado
        VAR DemitidosMesSelecionado =
            [Demissões Mes Atual]
        VAR DemitidosMesAnterior =
            CALCULATE(
                [Qtd Empregados Demitidos],
                PREVIOUSMONTH(D_CALENDARIO[Data])
            )
        RETURN DIVIDE(DemitidosMesSelecionado - DemitidosMesAnterior, DemitidosMesAnterior),
        // Se não há filtro, calcula MoM do mês máximo da base
        VAR MaxData = MAX(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO])
        VAR MesAnteriorData = EOMONTH(MaxData, -1)
        VAR DemitidosMaxMes = [Demissões Mes Atual]
        VAR DemitidosMesAnterior =
            CALCULATE(
                [Qtd Empregados Demitidos],
                FILTER(
                    F_EMPREGADOS_DEMITIDOS,
                    YEAR(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO]) = YEAR(MesAnteriorData) &&
                    MONTH(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO]) = MONTH(MesAnteriorData)
                )
            )
        RETURN DIVIDE(DemitidosMaxMes - DemitidosMesAnterior, DemitidosMesAnterior)
    )
RETURN
MoM
```

**% YoY Adiant**
```dax
% YoY Adiant =
VAR ATUAL = [ADIANTAMENTO TOTAL]
VAR ANTERIOR =
    CALCULATE(
        [ADIANTAMENTO TOTAL],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Benefícios**
```dax
% YoY Benefícios =
VAR ATUAL = [Benefícios]
VAR ANTERIOR =
    CALCULATE(
        [Benefícios],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Desc**
```dax
% YoY Desc =
VAR ATUAL = [DESCONTOS]
VAR ANTERIOR =
    CALCULATE(
        [DESCONTOS],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Final**
```dax
% YoY Final =
VAR ATUAL = [CUSTO FINAL]
VAR ANTERIOR =
    CALCULATE(
        [CUSTO FINAL],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Funci. Folha** · formato: `0.0%;-0.0%;0.0%`
```dax
% YoY Funci. Folha =
VAR ATUAL = [Total de funcionários folha]
VAR ANTERIOR =
    CALCULATE(
        [Total de funcionários folha],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Liqu**
```dax
% YoY Liqu =
VAR ATUAL = [LÍQUIDO]
VAR ANTERIOR =
    CALCULATE(
        [LÍQUIDO],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY PROMOCOES** · formato: `0.0%;-0.0%;0.0%`
```dax
% YoY PROMOCOES =
VAR ATUAL = [PROMOCOES]
VAR ANTERIOR =
    CALCULATE(
        [PROMOCOES],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Prov** · formato: `0%;-0%;0%`
```dax
% YoY Prov =
VAR ATUAL = [PROVENTOS]
VAR ANTERIOR =
    CALCULATE(
        [PROVENTOS],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Salario Base**
```dax
% YoY Salario Base =
VAR ATUAL = [SALÁRIOS (Dias Normais)]
VAR ANTERIOR =
    CALCULATE(
        [SALÁRIOS (Dias Normais)],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY Total**
```dax
% YoY Total =
VAR ATUAL = [TOTAL RECEBIDO]
VAR ANTERIOR =
    CALCULATE(
        [TOTAL RECEBIDO],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY VA**
```dax
% YoY VA =
VAR ATUAL = [VA]
VAR ANTERIOR =
    CALCULATE(
        [VA],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**% YoY VT**
```dax
% YoY VT =
VAR ATUAL = [VT]
VAR ANTERIOR =
    CALCULATE(
        [VT],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
YOY
```

**Ativos MoM** · formato: `0`
```dax
Ativos MoM =
VAR UltimaDataSelecionada = MAX(D_CALENDARIO[Data])
VAR UltimoMesAnterior = EOMONTH(UltimaDataSelecionada, -1)
RETURN
CALCULATE (
    DISTINCTCOUNT(F_EMPREGADOS_GERAL[ID_EMPREGADO]),
    F_EMPREGADOS_GERAL[DATA_ADMISSAO] <= UltimoMesAnterior,
    ISBLANK(F_EMPREGADOS_GERAL[DATA_DEMISSAO]) ||
        F_EMPREGADOS_GERAL[DATA_DEMISSAO] > UltimoMesAnterior
)
```

**V | Var MoM Admissões**
```dax
V | Var MoM Admissões =
var vNum = FORMAT([Var MoM ADMISSÕES],"+0,0;-0,0;0")
var vPerc = FORMAT([% MoM ADMISSÕES],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Ativos**
```dax
V | Var MoM Ativos =
var vNum = FORMAT([Var MoM ATIVOS],"+0,0;-0,0;0")
var vPerc = FORMAT([% MoM ATIVOS],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Demissões**
```dax
V | Var MoM Demissões =
var vNum = FORMAT([Var MoM DEMISSÕES],"+0,0;-0,0;0")
var vPerc = FORMAT([% MoM DEMISSÕES],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Promocoes**
```dax
V | Var MoM Promocoes =
var vNum = FORMAT([Var MoM PROMOCOES],"+0,0;-0,0;0")
var vPerc = FORMAT([% MoM PROMOCOES],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Adiant**
```dax
V | Var YoY Adiant =
var vNum = FORMAT([Var YoY Adiant],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Adiant],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Benefícios**
```dax
V | Var YoY Benefícios =
var vNum = FORMAT([Var YoY Benefícios],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Benefícios],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Desconto**
```dax
V | Var YoY Desconto =
var vNum = FORMAT([Var YoY Desc],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Desc],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Final**
```dax
V | Var YoY Final =
var vNum = FORMAT([Var YoY Final],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Final],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Funci. Folha**
```dax
V | Var YoY Funci. Folha =
var vNum = FORMAT([Var YoY Funci. Folha],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Funci. Folha],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Liquido**
```dax
V | Var YoY Liquido =
var vNum = FORMAT([Var YoY Liqu],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Liqu],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Promocoes**
```dax
V | Var YoY Promocoes =
var vNum = FORMAT([Var YoY PROMOCOES],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY PROMOCOES],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Proventos**
```dax
V | Var YoY Proventos =
var vNum = FORMAT([Var YoY Prov],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Prov],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Salario base**
```dax
V | Var YoY Salario base =
var vNum = FORMAT([Var YoY Salario Base],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Salario Base],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY Total**
```dax
V | Var YoY Total =
var vNum = FORMAT([Var YoY Total],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY Total],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY VA**
```dax
V | Var YoY VA =
var vNum = FORMAT([Var YoY VA],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY VA],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var YoY VT**
```dax
V | Var YoY VT =
var vNum = FORMAT([Var YoY VT],"+0,0;-0,0;0")
var vPerc = FORMAT([% YoY VT],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**Var MoM ADMISSÕES** · formato: `#,0`
```dax
Var MoM ADMISSÕES =
VAR CONTEXTO = [Qtd Empregados Admitidos]
VAR LM =
    CALCULATE(
        [Qtd Empregados Admitidos],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
VARIACAO
```

**Var MoM ATIVOS** · formato: `0`
```dax
Var MoM ATIVOS =
VAR CONTEXTO = [EmpregadosAtivosNoMes]
VAR LM = [Ativos MoM]
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
VARIACAO
```

**Var MoM DEMISSÕES** · formato: `0`
```dax
Var MoM DEMISSÕES =
VAR CONTEXTO = [Qtd Empregados Demitidos]
VAR LM =
    CALCULATE(
        [Qtd Empregados Demitidos],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
VARIACAO
```

**Var MoM Horas50%**
```dax
Var MoM Horas50% =
VAR CONTEXTO = [Horas50%]
VAR LM =
    CALCULATE(
        [Horas50%],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
CONTEXTO
```

**Var MoM PROMOCOES** · formato: `0`
```dax
Var MoM PROMOCOES =
VAR CONTEXTO = [PROMOCOES]
VAR LM =
    CALCULATE(
        [PROMOCOES],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = CONTEXTO - LM
VAR MOM = COALESCE(DIVIDE(VARIACAO, LM),"-")
RETURN
VARIACAO
```

**Var MoMHoras50%_HHMMSS**
```dax
Var MoMHoras50%_HHMMSS =
VAR total = [Var MoM Horas50%]
VAR h = INT(total)
VAR m = INT(MOD(total * 60, 60))
VAR s = ROUND(MOD(total * 3600, 60), 0)
RETURN
FORMAT(h, "0") & ":" & FORMAT(m, "00") & ":" & FORMAT(s, "00")
```

**Var YoY Adiant**
```dax
Var YoY Adiant =
VAR ATUAL = [ADIANTAMENTO TOTAL]
VAR ANTERIOR =
    CALCULATE(
        [ADIANTAMENTO TOTAL],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY Benefícios**
```dax
Var YoY Benefícios =
VAR ATUAL = [Benefícios]
VAR ANTERIOR =
    CALCULATE(
        [Benefícios],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY Desc**
```dax
Var YoY Desc =
VAR ATUAL = [DESCONTOS]
VAR ANTERIOR =
    CALCULATE(
        [DESCONTOS],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY Final**
```dax
Var YoY Final =
VAR ATUAL = [CUSTO FINAL]
VAR ANTERIOR =
    CALCULATE(
        [CUSTO FINAL],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY Funci. Folha** · formato: `0`
```dax
Var YoY Funci. Folha =
VAR ATUAL = [Total de funcionários folha]
VAR ANTERIOR =
    CALCULATE(
        [Total de funcionários folha],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
VARIACAO
```

**Var YoY Liqu**
```dax
Var YoY Liqu =
VAR ATUAL = [LÍQUIDO]
VAR ANTERIOR =
    CALCULATE(
        [LÍQUIDO],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY PROMOCOES** · formato: `0`
```dax
Var YoY PROMOCOES =
VAR ATUAL = [PROMOCOES]
VAR ANTERIOR =
    CALCULATE(
        [PROMOCOES],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
VARIACAO
```

**Var YoY Prov**
```dax
Var YoY Prov =
VAR ATUAL = [PROVENTOS]
VAR ANTERIOR =
    CALCULATE(
        [PROVENTOS],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY Salario Base**
```dax
Var YoY Salario Base =
VAR ATUAL = [SALÁRIOS (Dias Normais)]
VAR ANTERIOR =
    CALCULATE(
        [SALÁRIOS (Dias Normais)],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
VAR YOY = COALESCE(DIVIDE(VARIACAO, ANTERIOR),"-")
RETURN
VARIACAO
```

**Var YoY Total**
```dax
Var YoY Total =
VAR ATUAL = [TOTAL RECEBIDO]
VAR ANTERIOR =
    CALCULATE(
        [TOTAL RECEBIDO],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY VA**
```dax
Var YoY VA =
VAR ATUAL = [VA]
VAR ANTERIOR =
    CALCULATE(
        [VA],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var YoY VT**
```dax
Var YoY VT =
VAR ATUAL = [VT]
VAR ANTERIOR =
    CALCULATE(
        [VT],
        SAMEPERIODLASTYEAR(
            D_CALENDARIO[Data]
        )
    )
VAR VARIACAO = ATUAL - ANTERIOR
RETURN
VARIACAO
```

**Var_MoM_Atual_DEMISSOES_Valor** · formato: `0`
```dax
Var_MoM_Atual_DEMISSOES_Valor =
VAR MesFiltrado = HASONEVALUE(D_CALENDARIO[Mês Abrev])  // verifica se usuário selecionou mês
VAR Variacao =
    IF(
        MesFiltrado,
        // Se há filtro, calcula variação do mês selecionado
        VAR DemitidosMesSelecionado = [Demissões Mes Atual]
        VAR DemitidosMesAnterior =
            CALCULATE(
                [Qtd Empregados Demitidos],
                PREVIOUSMONTH(D_CALENDARIO[Data])
            )
        RETURN DemitidosMesSelecionado - DemitidosMesAnterior,
        // Se não há filtro, calcula variação do mês máximo da base
        VAR MaxData = MAX(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO])
        VAR MesAnteriorData = EOMONTH(MaxData, -1)
        VAR DemitidosMaxMes = [Demissões Mes Atual]
        VAR DemitidosMesAnterior =
            CALCULATE(
                [Qtd Empregados Demitidos],
                FILTER(
                    F_EMPREGADOS_DEMITIDOS,
                    YEAR(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO]) = YEAR(MesAnteriorData) &&
                    MONTH(F_EMPREGADOS_DEMITIDOS[DATA_DEMISSAO]) = MONTH(MesAnteriorData)
                )
            )
        RETURN DemitidosMaxMes - DemitidosMesAnterior
    )
RETURN
Variacao
```

### Storytelling / Visuais (10)

**Condicional Tenure** · formato: `0`
```dax
Condicional Tenure =
IF([Tempo Médio de Permanência (Tenure Anos)] <= [Meta Tenure], 1, 0)
```

**Condicional Turn Over** · formato: `0`
```dax
Condicional Turn Over =
IF([% Turn Over Contexto] <= [Meta Turn Over], 0, 1)
```

**Cor da Métrica 1**
```dax
Cor da Métrica 1 =
SWITCH(
    SELECTEDVALUE('_Variáveis_Custos'[_Variáveis_Custos Campos]),
    NAMEOF('Medidas'[TOTAL RECEBIDO]), "#0D7BA7",
     NAMEOF('Medidas'[LÍQUIDO]), "#0D7BA7",
    NAMEOF('Medidas'[PROVENTOS]), "#0D7BA7",        
    NAMEOF('Medidas'[DESCONTOS]), "#C76F75",
    NAMEOF('Medidas'[ADIANTAMENTO40]), "#0D7BA7",
    NAMEOF('Medidas'[COMPLEMENTO]), "#0D7BA7",
    NAMEOF('Medidas'[Benefícios]), "#C195B9",
    NAMEOF('Medidas'[VT]), "#C195B9",
    NAMEOF('Medidas'[VA]), "#C195B9",
    NAMEOF('Medidas'[PL]), "#C195B9",
    NAMEOF('Medidas'[CUSTO FINAL]), "#6A6666", 
    NAMEOF('Medidas'[SALÁRIOS (Dias Normais)]), "#478FD1",
    "#000000"
)
```

**Cor da Métrica 2**
```dax
Cor da Métrica 2 =
SWITCH(
    SELECTEDVALUE('_Prov_Desc_2'[_Prov_Desc_2 Campos]),
    NAMEOF('Medidas'[TOTAL RECEBIDO]), "#0D7BA7",
    NAMEOF('Medidas'[LÍQUIDO]), "#0D7BA7",
    NAMEOF('Medidas'[PROVENTOS]), "#0D7BA7",        
    NAMEOF('Medidas'[DESCONTOS]), "#C76F75",
    NAMEOF('Medidas'[ADIANTAMENTO40]), "##0D7BA7",
    NAMEOF('Medidas'[COMPLEMENTO]), "##0D7BA7",
    NAMEOF('Medidas'[Benefícios]), "#C195B9",
    NAMEOF('Medidas'[VT]), "#C195B9",
    NAMEOF('Medidas'[VA]), "#C195B9",
    NAMEOF('Medidas'[PL]), "#C195B9",
    NAMEOF('Medidas'[CUSTO FINAL]), "#6A6666",      
    "#000000"
)
```

**Cor da Métrica 3**
```dax
Cor da Métrica 3 =
SWITCH(
    SELECTEDVALUE('_Hist_Custos'[Hist_Prov_Desc Campos]),
    NAMEOF('Medidas'[TOTAL RECEBIDO]), "#0D7BA7",
    NAMEOF('Medidas'[LÍQUIDO]), "#0D7BA7",
    NAMEOF('Medidas'[PROVENTOS]), "#0D7BA7",        
    NAMEOF('Medidas'[DESCONTOS]), "#C76F75",
    NAMEOF('Medidas'[ADIANTAMENTO40]), "#0D7BA7",
    NAMEOF('Medidas'[COMPLEMENTO]), "#0D7BA7",
    NAMEOF('Medidas'[Benefícios]), "#C195B9",
    NAMEOF('Medidas'[VT]), "#C195B9",
    NAMEOF('Medidas'[VA]), "#C195B9",
    NAMEOF('Medidas'[PL]), "#C195B9",
    NAMEOF('Medidas'[CUSTO FINAL]), "#6A6666",  
    NAMEOF('Medidas'[SALÁRIOS (Dias Normais)]), "#478FD1",
    "#000000"
)
```

**Cor da Métrica 4**
```dax
Cor da Métrica 4 =
SWITCH(
    SELECTEDVALUE('_Cargo_CentroDeCusto'[_Cargo_CentroDeCusto]),
    NAMEOF('Medidas'[TOTAL RECEBIDO]), "#094780",
    NAMEOF('Medidas'[LÍQUIDO]), "#0D7BA7",
    NAMEOF('Medidas'[PROVENTOS]), "#094780",        
    NAMEOF('Medidas'[DESCONTOS]), "#C76F75",
    NAMEOF('Medidas'[ADIANTAMENTO40]), "#094780",
    NAMEOF('Medidas'[COMPLEMENTO]), "#0D7BA7",
    NAMEOF('Medidas'[VT]), "#368598",
    NAMEOF('Medidas'[VA]), "#636BCB",
    NAMEOF('Medidas'[PL]), "#C195B9",
    NAMEOF('Medidas'[CUSTO FINAL]), "#6A6666",      
    "#000000"
)
```

**Texto_Filtros_TurnOver**
```dax
Texto_Filtros_TurnOver =
VAR Mes = MAX(D_CALENDARIO[Nome do Mês])
VAR Ano = MAX(D_CALENDARIO[Ano])
RETURN
    " Ano Filtrado " & Ano & " Mês Filtrado " & Mes
```

**Texto_Periodo_Banco**
```dax
Texto_Periodo_Banco =
VAR Ano = MAX(D_CALENDARIO[Ano])
VAR Periodo = COALESCE(SELECTEDVALUE(F_BANCO_HORAS[Período]), "Nenhum")
RETURN
  " Ano Filtrado: " & Ano &"  " & "|" &"  "& " Período Filtrado: " & Periodo
```

**Valor Cascata** · formato: `#,0.00`
```dax
Valor Cascata =
VAR EtapaSel = SELECTEDVALUE(Etapas[Etapa])

RETURN
SWITCH(
    EtapaSel,
    "Proventos",            [Proventos],
    "Descontos",          - [Descontos],
    "Adiantamento",              [ADIANTAMENTO40],
    "Complemento",          [Complemento]
)
```

**Vs Ano Ant.**
```dax
Vs Ano Ant. =
"vs. "&COALESCE(
    SELECTEDVALUE(D_CALENDARIO[Ano]) - 1, "-"
)
```

### Testes / Validação de Dados (4)

**Teste Admitidos** · formato: `0`
```dax
Teste Admitidos =
CALCULATE (
    DISTINCTCOUNT ( F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL] ),
    FILTER (
        F_EMPREGADOS_GERAL,
        MONTH ( F_EMPREGADOS_GERAL[DATA_ADMISSAO] ) = MONTH ( MAX ( D_CALENDARIO[Data] ) )
            && YEAR ( F_EMPREGADOS_GERAL[DATA_ADMISSAO] ) = YEAR ( MAX ( D_CALENDARIO[Data] ) )
    )
)
```

**Teste Ativos Esperados** · formato: `0`
```dax
Teste Ativos Esperados =
VAR AtivosMesAnterior =
    CALCULATE ( [Teste Ativos Reais], DATEADD ( D_CALENDARIO[Data], -1, MONTH ) )
VAR Entradas = [Teste Admitidos]
VAR Saidas = [Teste Demitidos]
RETURN
AtivosMesAnterior + Entradas - Saidas
```

**Teste Ativos Reais** · formato: `0`
```dax
Teste Ativos Reais =
CALCULATE (
    DISTINCTCOUNT ( F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL] ),
    F_EMPREGADOS_GERAL[DATA_ADMISSAO] <= MAX ( D_CALENDARIO[Data] ),
    ISBLANK ( F_EMPREGADOS_GERAL[DATA_DEMISSAO] )
        || F_EMPREGADOS_GERAL[DATA_DEMISSAO] > MAX ( D_CALENDARIO[Data] )
)
```

**Teste Demitidos** · formato: `0`
```dax
Teste Demitidos =
CALCULATE (
    DISTINCTCOUNT ( F_EMPREGADOS_GERAL[ID_EMPREGADO_GERAL] ),
    FILTER (
        F_EMPREGADOS_GERAL,
        MONTH ( F_EMPREGADOS_GERAL[DATA_DEMISSAO] ) = MONTH ( MAX ( D_CALENDARIO[Data] ) )
            && YEAR ( F_EMPREGADOS_GERAL[DATA_DEMISSAO] ) = YEAR ( MAX ( D_CALENDARIO[Data] ) )
    )
)
```

### Análise de Pareto (10)

Medidas de apoio a um visual de curva de Pareto (80/20), isoladas em tabelas de medidas próprias (`Medidas Pareto` e `Seleção_Pareto`).

**`Medidas Pareto` · % Aux Seleção Pareto**
```dax
% Aux Seleção Pareto =
1 - [Valor Seleção_Pareto]
```

**`Medidas Pareto` · % Func Aux** · formato: `0%;-0%;0%`
```dax
% Func Aux =
1 - [% Funcionários]
```

**`Medidas Pareto` · % Funcionários** · formato: `0%;-0%;0%`
```dax
% Funcionários =
DIVIDE([Qtd Funcionários Pareto], [Qtd Funcionários com Total Recebido > 0])
```

**`Medidas Pareto` · % Pareto** · formato: `0.00%;-0.00%;0.00%`
```dax
% Pareto =
VAR SALARIO_TOTAL =
    CALCULATE(
            [TOTAL RECEBIDO],
            ALLSELECTED(D_EMPREGADOS[NOMES])
    )
RETURN
DIVIDE([Custo_Salário_Acumulado], SALARIO_TOTAL)
```

**`Medidas Pareto` · Custo_Salario Par**
```dax
Custo_Salario Par =
CALCULATE(
        [TOTAL RECEBIDO],
        FILTER(
            ALLSELECTED(D_EMPREGADOS[NOMES]),
            [% Pareto] <= 'Seleção_Pareto'[Valor Seleção_Pareto]
        )
    )
```

**`Medidas Pareto` · Custo_Salário_Acumulado**
```dax
Custo_Salário_Acumulado =
VAR Contexto = [TOTAL RECEBIDO]
VAR Acumulado =
    CALCULATE(
            [TOTAL RECEBIDO],
            FILTER(
                ALLSELECTED(D_EMPREGADOS[NOMES]),
                [TOTAL RECEBIDO] >= Contexto
            )
    )
RETURN
Acumulado
```

**`Medidas Pareto` · Filtro Pareto** · formato: `0`
```dax
Filtro Pareto =
IF([% Pareto] <= [Valor Seleção_Pareto], 1, 0)
```

**`Medidas Pareto` · Qtd Funcionários Pareto** · formato: `0`
```dax
Qtd Funcionários Pareto =
CALCULATE(
        COUNTROWS(
            FILTER(ALLSELECTED(D_EMPREGADOS[NOMES]),
            [% Pareto] <= [Valor Seleção_Pareto]
            )
        )
    )
```

**`Medidas Pareto` · Texto_Funcionarios_Custo**
```dax
Texto_Funcionarios_Custo =
VAR qtdFunc = [Qtd Funcionários Pareto]
VAR percCusto = [Valor Seleção_Pareto]
VAR Custo = [Custo_Salario Par]
RETURN
    FORMAT(qtdFunc, "#,0") &
    " funcionários representam " &
    FORMAT(percCusto, "0%") &
    " do custo salarial, totalizando " &
    FORMAT(Custo, "#,##0.00")
```

**`Seleção_Pareto` · Valor Seleção_Pareto**
```dax
Valor Seleção_Pareto =
SELECTEDVALUE('Seleção_Pareto'[Seleção_Pareto], 8)
```
