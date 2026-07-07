# Modelo de Dados — Dashboard de Ocorrências (Power BI)

Documentação técnica do modelo semântico deste projeto: tabelas, relacionamentos e medidas DAX, extraídas diretamente do `.pbix` via DMVs do modelo tabular.

## Tabelas do modelo

| Tabela | Tipo | Colunas | Origem |
|---|---|---|---|
| `fRetornos` | Fato | 19 | Oracle (ERP) |
| `fNotas` | Fato | 13 | Oracle (ERP) |
| `dCalendario` | Dimensão | 10 | Power Query (calculada) |
| `dCliente` | Dimensão | 7 | Oracle (ERP) |
| `dTransportadora` | Dimensão | 7 | Oracle (ERP) |
| `dOcorrências` | Dimensão | 6 | Oracle (ERP) |
| `dRegião` | Dimensão | 5 | Oracle (ERP) |
| `dUsuários` | Dimensão | 3 | Oracle (ERP) |
| `dVendedor` | Dimensão | 3 | Oracle (ERP) |
| `dCentroResultado` | Dimensão | 2 | Oracle (ERP) |
| `dTipoEntrega` | Dimensão | 2 | Oracle (ERP) |
| `Eixo X Calendário` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Eixo X Média SAC` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Filtros Curtos` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Filtros SAC` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Filtros SAC 2` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Histórico Estratégico` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Linha` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Média Diária SAC` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Pendentes Ext e Int` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Prazo` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Variáveis segunda página` | Field parameter / auxiliar de visual | 3 | Criada no modelo |

## Relacionamentos

| De | Coluna | Cardinalidade | Para | Coluna | Ativo | Filtro |
|---|---|---|---|---|---|---|
| `dCalendario` | Data | *:1 | `LocalDateTable_1c04f9bb-3db2-4307-8ee3-8c6adfc9edcc` | Date | Sim | Único |
| `fNotas` | AD_DTRETORNO | *:1 | `dCalendario` | Data | Sim | Único |
| `fNotas` | COD_REGIAO | *:1 | `dRegião` | CODREG | Sim | Único |
| `fNotas` | COD_TRANSPORTADORA | *:1 | `dTransportadora` | CODPARC | Sim | Único |
| `fNotas` | CODCENCUS | *:1 | `dCentroResultado` | CODCENCUS | Sim | Único |
| `fNotas` | CODPARC | *:1 | `dCliente` | CODPARC | Sim | Único |
| `fNotas` | CODVEND | *:1 | `dVendedor` | CODVEND | Sim | Único |
| `fNotas` | DTFATUR | *:1 | `LocalDateTable_eadc0933-0988-44a8-a301-a11f99b8e9d0` | Date | Sim | Único |
| `fNotas` | TIPO_ENTREGA | *:1 | `dTipoEntrega` | CODTIP | Sim | Único |
| `fRetornos` | COD_CENTRO_DE_RESULTADO | *:1 | `dCentroResultado` | CODCENCUS | Sim | Único |
| `fRetornos` | COD_OCORRENCIA | *:1 | `dOcorrências` | CODHIST | Sim | Único |
| `fRetornos` | COD_REGIAO | *:1 | `dRegião` | CODREG | Sim | Único |
| `fRetornos` | COD_TRANSPORTADORA | *:1 | `dTransportadora` | CODPARC | Sim | Único |
| `fRetornos` | COD_USUARIO | *:1 | `dUsuários` | CODUSU | Sim | Único |
| `fRetornos` | COD_VENDEDOR | *:1 | `dVendedor` | CODVEND | Sim | Único |
| `fRetornos` | CODPARC | *:1 | `dCliente` | CODPARC | Sim | Único |
| `fRetornos` | DATA_ABERTURA_OCORRENCIA | *:1 | `dCalendario` | Data | Sim | Único |
| `fRetornos` | DATA_FECHAMENTO_OCORRENCIA | *:1 | `LocalDateTable_76ffcbbe-7036-4ea7-ba45-0c872eb7fbe3` | Date | Sim | Único |
| `fRetornos` | TIPO_ENTREGA | *:1 | `dTipoEntrega` | CODTIP | Sim | Único |

## Medidas DAX por pasta

### SAC geral (10)

**% SAC** · formato: `0.0%;-0.0%;0.0%`
```dax
% SAC =
DIVIDE([Total SAC], [Total de Notas])
```

**% TOTAL DE SAC** · formato: `#,0%;-#,0%;#,0%`
```dax
% TOTAL DE SAC =
VAR TotalSac = [Total SAC]
VAR AllOC =    
    CALCULATE(
        [Total SAC],
    ALL('dOcorrências'[DESCRHIST])
    )
VAR Porcent = DIVIDE(TotalSac, AllOC)
RETURN
Porcent
```

**% YoY SAC Pendente**
```dax
% YoY SAC Pendente =
VAR AnoAtual = [SAC Pendente]
VAR LY =
    CALCULATE(
        [SAC Pendente],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = AnoAtual - LY
RETURN
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY SAC Resolvido** · formato: `0%;-0%;0%`
```dax
% YoY SAC Resolvido =
VAR AnoAtual = [SAC Resolvido]
VAR LY =
    CALCULATE(
        [SAC Resolvido],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = AnoAtual - LY
RETURN
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY Total SAC** · formato: `0%;-0%;0%`
```dax
% YoY Total SAC =
VAR AnoAtual = [Total SAC]
VAR LY =
    CALCULATE(
        [Total SAC],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = AnoAtual - LY
RETURN
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**Condicao Pendentes**
```dax
Condicao Pendentes =
VAR Pendentes = [SAC Pendente]
VAR Icone = IF(Pendentes > 0, "🔴", "🟢")
RETURN
Icone
```

**Condicao Resolvidos**
```dax
Condicao Resolvidos =
VAR Resolvidos = [SAC Resolvido]
VAR Icone = IF(Resolvidos > 0, "🟢", "🔴")
RETURN
Icone
```

**SAC Pendente** · formato: `#,0`
```dax
SAC Pendente =
COALESCE(CALCULATE(
        [Total SAC],
        fRetornos[PENDENTE] = "S"
    ), 0)
```

**SAC Resolvido** · formato: `#,0`
```dax
SAC Resolvido =
COALESCE(CALCULATE(
        [Total SAC],
        fRetornos[PENDENTE] = "N"
    ), 0)
```

**Total SAC** · formato: `#,0`
```dax
Total SAC =
COALESCE(COUNTROWS(fRetornos), 0)
```

### SAC externo (4)

**% SAC EXTERNO** · formato: `0.0%;-0.0%;0.0%`
```dax
% SAC EXTERNO =
DIVIDE([SAC Externo], [Total de Notas])
```

**% YoY SAC Externo** · formato: `0%;-0%;0%`
```dax
% YoY SAC Externo =
VAR AnoAtual = [SAC Externo]
VAR LY =
    CALCULATE(
        [SAC Externo],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = AnoAtual - LY
RETURN
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**Meta SAC externo** · formato: `0.0%;-0.0%;0.0%`
```dax
Meta SAC externo =
0.03
```

**SAC Externo** · formato: `#,0`
```dax
SAC Externo =
CALCULATE(
        [Total SAC],
        'dOcorrências'[CLASSIFICACAO] = "Externo"
    )
```

### SAC interno (4)

**% SAC INTERNO** · formato: `0.0%;-0.0%;0.0%`
```dax
% SAC INTERNO =
DIVIDE([SAC Interno], [Total de Notas])
```

**% YoY SAC Interno** · formato: `0%;-0%;0%`
```dax
% YoY SAC Interno =
VAR AnoAtual = [SAC Interno]
VAR LY =
    CALCULATE(
        [SAC Interno],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = AnoAtual - LY
RETURN
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**Meta SAC interno** · formato: `0.0%;-0.0%;0.0%`
```dax
Meta SAC interno =
0.04
```

**SAC Interno** · formato: `#,0`
```dax
SAC Interno =
CALCULATE(
        [Total SAC],
        'dOcorrências'[CLASSIFICACAO] = "Interno"
    )
```

### aux (7)

**% YoY Total Notas** · formato: `#,0%;-#,0%;#,0%`
```dax
% YoY Total Notas =
VAR AnoAtual = [Total de Notas]
VAR LY =
    CALCULATE(
        [Total de Notas],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = AnoAtual - LY
RETURN
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**CorBarra**
```dax
CorBarra =
SWITCH(
    TRUE(),
    SELECTEDVALUE('dOcorrências'[CLASSIFICACAO]) = "Externo", "#AD5129",
    SELECTEDVALUE('dOcorrências'[CLASSIFICACAO]) = "Interno", "#666666",
    "#094780"
)
```

**Ext. Média Diária SAC**
```dax
Ext. Média Diária SAC =
AVERAGEX(
    VALUES(dCalendario[Data]),
    [SAC Externo]
)
```

**Int. Média Diária SAC**
```dax
Int. Média Diária SAC =
AVERAGEX(
    VALUES(dCalendario[Data]),
    [SAC Interno]
)
```

**Média Diária SAC** · formato: `#,0`
```dax
Média Diária SAC =
AVERAGEX(
    VALUES(dCalendario[Data]),
    [Total SAC]
)
```

**Total de Notas** · formato: `#,0`
```dax
Total de Notas =
COALESCE(COUNTROWS(fNotas), 0)
```

**vs Ano Interior**
```dax
vs Ano Interior =
"vs. "&COALESCE(SELECTEDVALUE(dCalendario[Ano])-1, "-")
```
