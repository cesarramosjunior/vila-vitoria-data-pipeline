# Modelo de Dados — Custo de Frete (Power BI)

Documentação técnica do modelo semântico deste projeto: tabelas, relacionamentos e medidas DAX, extraídas diretamente do `.pbix` via DMVs do modelo tabular.

## Tabelas do modelo

| Tabela | Tipo | Colunas | Origem |
|---|---|---|---|
| `fOrdemDeCarga` | Fato | 22 | Oracle (ERP) |
| `fValorFrete` | Fato | 7 | Oracle (ERP) |
| `fValorDespesas` | Fato | 7 | Oracle (ERP) |
| `dCalendário` | Dimensão | 8 | Power Query (calculada) |
| `dClientes` | Dimensão | 8 | Oracle (ERP) |
| `dOrdem` | Dimensão | 5 | Oracle (ERP) |
| `dRegião` | Dimensão | 5 | Oracle (ERP) |
| `dTiposDeEntrega` | Dimensão | 2 | Oracle (ERP) |
| `dTransportadoras` | Dimensão | 7 | Oracle (ERP) |
| `dVeículos` | Dimensão | 6 | Oracle (ERP) |
| `_Hist_X` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Medias_Tela1` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Medidas_LY` | Field parameter / auxiliar de visual | 3 | Criada no modelo |

## Relacionamentos

| De | Coluna | Cardinalidade | Para | Coluna | Ativo | Filtro |
|---|---|---|---|---|---|---|
| `dCalendário` | Data | *:1 | `LocalDateTable_2d65603c-2869-4f14-ae07-1cb3dbdfeecd` | Date | Sim | Único |
| `fOrdemDeCarga` | CODPARC | *:1 | `dClientes` | CODPARC | Sim | Único |
| `fOrdemDeCarga` | CODPARCTRANSP | *:1 | `dTransportadoras` | CODPARC | Sim | Único |
| `fOrdemDeCarga` | CODREG | *:1 | `dRegião` | CODREG | Sim | Único |
| `fOrdemDeCarga` | CODVEICULO | *:1 | `dVeículos` | CODVEICULO | Sim | Único |
| `fOrdemDeCarga` | DT_RETORNO | *:1 | `dCalendário` | Data | Sim | Único |
| `fOrdemDeCarga` | DTENTSAI | *:1 | `LocalDateTable_f66baa7d-5d15-4b36-9c16-6a71bb7255cd` | Date | Sim | Único |
| `fOrdemDeCarga` | ORDEM_DE_CARGA | *:1 | `dOrdem` | ORDEMCARGA | Sim | Único |
| `fOrdemDeCarga` | TIPO_DE_ENTREGA | *:1 | `dTiposDeEntrega` | CODTIP | Sim | Único |
| `fValorDespesas` | CODPARCTRANSP | *:1 | `dTransportadoras` | CODPARC | Sim | Único |
| `fValorDespesas` | CODREG | *:1 | `dRegião` | CODREG | Sim | Único |
| `fValorDespesas` | CODTIP | *:1 | `dTiposDeEntrega` | CODTIP | Sim | Único |
| `fValorDespesas` | CODVEICULO | *:1 | `dVeículos` | CODVEICULO | Sim | Único |
| `fValorDespesas` | DT_RETORNO | *:1 | `dCalendário` | Data | Sim | Único |
| `fValorDespesas` | ORDEMCARGA | *:1 | `dOrdem` | ORDEMCARGA | Sim | Único |
| `fValorFrete` | CODPARCTRANSP | *:1 | `dTransportadoras` | CODPARC | Sim | Único |
| `fValorFrete` | CODREG | *:1 | `dRegião` | CODREG | Sim | Único |
| `fValorFrete` | CODVEICULO | *:1 | `dVeículos` | CODVEICULO | Sim | Único |
| `fValorFrete` | DTRETORNO | *:1 | `dCalendário` | Data | Sim | Único |
| `fValorFrete` | ORDEMCARGA | *:1 | `dOrdem` | ORDEMCARGA | Sim | Único |
| `fValorFrete` | TIPO_DE_ENTREGA | *:1 | `dTiposDeEntrega` | CODTIP | Sim | Único |

## Medidas DAX por pasta

### Geral (14)

**Capacidade Total** · formato: `#,0`
```dax
Capacidade Total =
SUMX (
    VALUES ( fOrdemDeCarga[ORDEM_DE_CARGA] ),
    VAR vVeiculo =
        CALCULATE ( SELECTEDVALUE ( fOrdemDeCarga[CODVEICULO] ) )
    VAR vCapacidade =
        CALCULATE (
            MAX ( 'dVeículos'[CAPACIDADE] ),
            'dVeículos'[CODVEICULO] = vVeiculo
        )
    RETURN
        vCapacidade
)
```

**CONTAGEM DE NOTAS** · formato: `#,0`
```dax
CONTAGEM DE NOTAS =
DISTINCTCOUNT(fOrdemDeCarga[NUMERO_NF])
```

**CONTAGEM DE OC** · formato: `#,0`
```dax
CONTAGEM DE OC =
VAR OrdensTabela1 = SELECTCOLUMNS(fOrdemDeCarga, "Ordem", fOrdemDeCarga[ORDEM_DE_CARGA])
//VAR OrdensTabela2 = SELECTCOLUMNS(fValorFrete, "Ordem", fValorFrete[ORDEMCARGA])
VAR Ordenstabela3 = SELECTCOLUMNS(fValorDespesas, "Ordem", fValorDespesas[ORDEMCARGA])
VAR TodasOrdens = UNION(OrdensTabela1, /*OrdensTabela2,*/ Ordenstabela3)
RETURN COUNTROWS(DISTINCT(TodasOrdens))
```

**Dif Meta vs Dispesas** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Dif Meta vs Dispesas =
[Total Despesas] - [Meta Despesas]
```

**Frete** · formato: `#,0.00`
```dax
Frete =
SUM(fOrdemDeCarga[VLRFRETE])
```

**Frete Sobre FAT do Mes** · formato: `0.00%;-0.00%;0.00%`
```dax
Frete Sobre FAT do Mes =
DIVIDE([Custo de Frete Mes], [Valor NF Mes Ultima Data])
```

**KM Médio**
```dax
KM Médio =
DIVIDE([KM Rodado], [CONTAGEM DE OC])
```

**KM Rodado** · formato: `#,0`
```dax
KM Rodado =
SUMX (
    VALUES ( fOrdemDeCarga[ORDEM_DE_CARGA] ),
    CALCULATE ( MAX ( fOrdemDeCarga[KMRODADO] ) )
)
```

**PESO BRUTO** · formato: `#,0`
```dax
PESO BRUTO =
SUM(fOrdemDeCarga[PESOBRUTO])
```

**Qtd. Entregas Final** · formato: `#,0`
```dax
Qtd. Entregas Final =
SUMX (
    VALUES ( fOrdemDeCarga[ORDEM_DE_CARGA] ),
    CALCULATE ( MAX ( fOrdemDeCarga[QTDENTREGASFIN] ) )
)
```

**Qtd. Entregas Inicial** · formato: `#,0`
```dax
Qtd. Entregas Inicial =
SUMX (
    VALUES ( fOrdemDeCarga[ORDEM_DE_CARGA] ),
    CALCULATE ( MAX ( fOrdemDeCarga[QTDENTREGAS] ) )
)
```

**Total Despesas** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Total Despesas =
SUM(fValorDespesas[TOTAL_DE_DESPESAS])
//VAR CustoFrete = SUM(fValorFrete[VLRFRETE])
//VAR CustoDespesas = SUM(fValorDespesas[TOTAL_DE_DESPESAS])
//VAR TotalDespesas = CustoFrete + CustoDespesas
//RETURN
//TotalDespesas
```

**Total Ordens de Carga** · formato: `0`
```dax
Total Ordens de Carga =
VAR OrdensTabela1 = SELECTCOLUMNS(fOrdemDeCarga, "Ordem", fOrdemDeCarga[ORDEM_DE_CARGA])
VAR OrdensTabela2 = SELECTCOLUMNS(fValorFrete, "Ordem", fValorFrete[ORDEMCARGA])
VAR TodasOrdens = UNION(OrdensTabela1, OrdensTabela2)
RETURN COUNTROWS(DISTINCT(TodasOrdens))
```

**Valor NF Mes Ultima Data**
```dax
Valor NF Mes Ultima Data =
VAR UltimaData = MAX(fOrdemDeCarga[DT_RETORNO])
VAR AnoUltimaData = YEAR(UltimaData)
VAR MesUltimaData = MONTH(UltimaData)
VAR VlrNFMesUltimaData =
    CALCULATE(
        [Valor total NF],
        YEAR('dCalendário'[Data]) = AnoUltimaData &&
        MONTH('dCalendário'[Data]) = MesUltimaData
    )
 RETURN
    VlrNFMesUltimaData
```

### Indicadores (14)

**% Custo** · formato: `0.00%;-0.00%;0.00%`
```dax
% Custo =
DIVIDE([Rateio Frete por Peso], [Valor total NF])
```

**% Ocupação** · formato: `0.00%;-0.00%;0.00%`
```dax
% Ocupação =
DIVIDE ([PESO BRUTO], [Capacidade Total])
```

**% Participação da Despesa** · formato: `0.00%;-0.00%;0.00%`
```dax
% Participação da Despesa =
DIVIDE([Total Despesas], [Despesa ALL])
```

**% PESO** · formato: `0%;-0%;0%`
```dax
% PESO =
VAR PesoTotal = [PESO BRUTO]
VAR PesoAll =
    CALCULATE(
        [PESO BRUTO],
        ALL(fOrdemDeCarga[PESOBRUTO],fOrdemDeCarga[NUMERO_NF])
    )
VAR RateioPeso = DIVIDE(PesoTotal, PesoAll)
RETURN
RateioPeso
```

**% SLA Entrega** · formato: `0.00%;-0.00%;0.00%`
```dax
% SLA Entrega =
DIVIDE([Qtd. Entregas Final], [Qtd. Entregas Inicial])
```

**Custo Sobre Faturamento** · formato: `0.00%;-0.00%;0.00%`
```dax
Custo Sobre Faturamento =
DIVIDE([Total Despesas], [Valor total NF])
```

**Média de Entregas** · formato: `0`
```dax
Média de Entregas =
DIVIDE([CONTAGEM DE NOTAS], [CONTAGEM DE OC])
```

**Média Qtd. Pedidos por Veiculo** · formato: `0`
```dax
Média Qtd. Pedidos por Veiculo =
DIVIDE([CONTAGEM DE NOTAS], [CONTAGEM DE OC])
```

**Média Valor OC** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Média Valor OC =
DIVIDE([Valor total NF], [CONTAGEM DE OC])
```

**Peso Médio OC** · formato: `#,0`
```dax
Peso Médio OC =
DIVIDE([PESO BRUTO], [Total Ordens de Carga])
```

**R$ por Kg** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
R$ por Kg =
DIVIDE([Valor total NF], [PESO BRUTO])
```

**Tarifa Media** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Tarifa Media =
DIVIDE([Total Despesas], [CONTAGEM DE OC])
```

**Ticket Médio** · formato: `"R$"\ #,0.0;-"R$"\ #,0.0;"R$"\ #,0.0`
```dax
Ticket Médio =
DIVIDE([Valor total NF], [Qtd. Entregas Final])
```

**Valor total NF** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Valor total NF =
SUM(fOrdemDeCarga[VLRNOTA])
```

### LY (22)

**% Custo YoY**
```dax
% Custo YoY =
VAR vAtual = [Custo Sobre Faturamento]
VAR vAnterior = [Custo Sobre Faturamento YoY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Despesas YoY**
```dax
% Despesas YoY =
VAR vAtual = [Total Despesas]
VAR vAnterior = [Despesas LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Faturamento YoY**
```dax
% Faturamento YoY =
VAR vFatAtual = [Valor total NF]
VAR vFatAnterior = [Faturamento LY]
VAR vPerc = DIVIDE( vFatAtual-vFatAnterior, vFatAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Média Vlr. OC YoY**
```dax
% Média Vlr. OC YoY =
VAR vAtual = [Média Valor OC]
VAR vAnterior = [Média Valor OC LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Ocupação YoY**
```dax
% Ocupação YoY =
VAR vAtual = [% Ocupação]
VAR vAnterior = [Ocupação LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Peso Médio YoY**
```dax
% Peso Médio YoY =
VAR vAtual = [Peso Médio OC]
VAR vAnterior = [Peso Médio LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Qtd. OC YoY**
```dax
% Qtd. OC YoY =
VAR vAtual = [CONTAGEM DE OC]
VAR vAnterior = [Ordem de Carga LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% R$/KL YoY**
```dax
% R$/KL YoY =
VAR vAtual = [R$ por Kg]
VAR vAnterior = [R$ por KL LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% SLA YoY**
```dax
% SLA YoY =
VAR vAtual = [% SLA Entrega]
VAR vAnterior = [SLA LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Tarifa Média YoY**
```dax
% Tarifa Média YoY =
VAR vAtual = [Tarifa Media]
VAR vAnterior = [Tarifa Média LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**% Ticket Médio YoY**
```dax
% Ticket Médio YoY =
VAR vAtual = [Ticket Médio]
VAR vAnterior = [Ticket Médio LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
VAR vFormat = FORMAT( vPerc, "0.0%;0.0%" )
RETURN
IF(
    vPerc > 0,
    UNICHAR(9650) & " " & vFormat,
    UNICHAR(9660) & " " & vFormat
)
```

**Custo Sobre Faturamento YoY** · formato: `0.00%;-0.00%;0.00%`
```dax
Custo Sobre Faturamento YoY =
CALCULATE(
    [Custo Sobre Faturamento],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Despesas LY** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Despesas LY =
CALCULATE(
    [Total Despesas],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Faturamento LY** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Faturamento LY =
CALCULATE(
    [Valor total NF],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Média Valor OC LY** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Média Valor OC LY =
CALCULATE(
    [Média Valor OC],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Ocupação LY** · formato: `0.00%;-0.00%;0.00%`
```dax
Ocupação LY =
CALCULATE(
    [% Ocupação],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Ordem de Carga LY** · formato: `#,0`
```dax
Ordem de Carga LY =
CALCULATE(
    [Total Ordens de Carga],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Peso Médio LY** · formato: `#,0`
```dax
Peso Médio LY =
CALCULATE(
    [Peso Médio OC],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**R$ por KL LY** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
R$ por KL LY =
CALCULATE(
    [R$ por Kg],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**SLA LY** · formato: `0.00%;-0.00%;0.00%`
```dax
SLA LY =
CALCULATE(
    [% SLA Entrega],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Tarifa Média LY** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Tarifa Média LY =
CALCULATE(
    [Tarifa Media],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

**Ticket Médio LY** · formato: `"R$"\ #,0.0;-"R$"\ #,0.0;"R$"\ #,0.0`
```dax
Ticket Médio LY =
CALCULATE(
    [Ticket Médio],
    SAMEPERIODLASTYEAR('dCalendário'[Data])
)
```

### Storytelling (22)

**Condição Meta Geral** · formato: `0`
```dax
Condição Meta Geral =
IF(
    [Custo Sobre Faturamento] > [Meta], 
    1,   // Representa a cor vermelha
    0    // Representa a cor verde
)
```

**Cor da Métrica BARRA**
```dax
Cor da Métrica BARRA =
SWITCH(
    SELECTEDVALUE('_Medias_Tela1'[_Medias_Tela1 Campos]),
    NAMEOF('Medidas'[CONTAGEM DE OC]), "#666666",
    NAMEOF('Medidas'[Custo Sobre Faturamento]), "#00438A",        
    NAMEOF('Medidas'[Valor total NF]), "#469CB7",
    NAMEOF('Medidas'[Total Despesas]), "#DE5E5E",
    NAMEOF('Medidas'[Tarifa Media]), "#93BBA6",
    NAMEOF('Medidas'[% Participação da Despesa]), "#2E7078",
    NAMEOF('Medidas'[Média Valor OC]), "#6969AD",
    NAMEOF('Medidas'[% Ocupação]), "#898F52",
    NAMEOF('Medidas'[% SLA Entrega]), "#703D57",
    NAMEOF('Medidas'[R$ por Kg]), "#957186",
    "#000000"
)
```

**Cor da Métrica RÓTULO**
```dax
Cor da Métrica RÓTULO =
SWITCH(
    SELECTEDVALUE('_Medias_Tela1'[_Medias_Tela1 Campos]),
    NAMEOF('Medidas'[CONTAGEM DE OC]), "#B3B3B3",
    NAMEOF('Medidas'[Custo Sobre Faturamento]), "#7E8E9E",        
    NAMEOF('Medidas'[Valor total NF]), "#00438A",
    NAMEOF('Medidas'[Total Despesas]), "#666666",
    "#000000"
)
```

**Cor Resultado Custo**
```dax
Cor Resultado Custo =
IF(
    [Custo Sobre Faturamento] > [Meta], 
    "Red",   
    "#00438A"    
)
```

**Farol Custo Ratiado**
```dax
Farol Custo Ratiado =
VAR CustoRateio = [% Custo]
RETURN
    IF(
        ISBLANK(CustoRateio),
        BLANK(),
        SWITCH(
            TRUE(),
            CustoRateio > 1, "🔴",  // Vermelho para valores maiores que 100%
            CustoRateio = 1, "🟡",  // Amarelo para 100%
            CustoRateio < 1, "🟢"   // Verde para valores menores que 100%
        )
    )
```

**Farol Custo Sobre Faturamento**
```dax
Farol Custo Sobre Faturamento =
VAR CustoSobreFaturamento = [Custo Sobre Faturamento]
RETURN
    IF(
        ISBLANK(CustoSobreFaturamento),
        BLANK(),
        SWITCH(
            TRUE(),
            CustoSobreFaturamento > 1, "🔴",  // Vermelho para valores maiores que 100%
            CustoSobreFaturamento = 1, "🟡",  // Amarelo para 100%
            CustoSobreFaturamento < 1, "🟢"   // Verde para valores menores que 100%
        )
    )
```

**Formatação Condição % Custo YoY**
```dax
Formatação Condição % Custo YoY =
VAR vAtual = [Custo Sobre Faturamento]
VAR vAnterior = [Custo Sobre Faturamento YoY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Red",
    vPerc < 0 , "Green",
    "Grey"
)
```

**Formatação Condição % Despesas YoY**
```dax
Formatação Condição % Despesas YoY =
VAR vAtual = [Total Despesas]
VAR vAnterior = [Despesas LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Red",
    vPerc < 0 , "Green",
    "Grey"
)
```

**Formatação Condição % Faturamento YoY**
```dax
Formatação Condição % Faturamento YoY =
VAR vAtual = [Valor total NF]
VAR vAnterior = [Faturamento LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Formatação Condição % Média Vlr. OC YoY**
```dax
Formatação Condição % Média Vlr. OC YoY =
VAR vAtual = [Média Valor OC]
VAR vAnterior = [Média Valor OC LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Formatação Condição % Ocupação YoY**
```dax
Formatação Condição % Ocupação YoY =
VAR vAtual = [% Ocupação]
VAR vAnterior = [Ocupação LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Formatação Condição % Peso Médio YoY**
```dax
Formatação Condição % Peso Médio YoY =
VAR vAtual = [Peso Médio OC]
VAR vAnterior = [Peso Médio LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Formatação Condição % Qtd. OC YoY**
```dax
Formatação Condição % Qtd. OC YoY =
VAR vAtual = [CONTAGEM DE OC]
VAR vAnterior = [Ordem de Carga LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Formatação Condição % R$/KL YoY**
```dax
Formatação Condição % R$/KL YoY =
VAR vAtual = [R$ por Kg]
VAR vAnterior = [R$ por KL LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Formatação Condição % SLA YoY**
```dax
Formatação Condição % SLA YoY =
VAR vAtual = [% SLA Entrega]
VAR vAnterior = [SLA LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Formatação Condição % Tarifa Média YoY**
```dax
Formatação Condição % Tarifa Média YoY =
VAR vAtual = [Tarifa Media]
VAR vAnterior = [Tarifa Média LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Red",
    vPerc < 0 , "Green",
    "Grey"
)
```

**Formatação Condição % Ticket Médio YoY**
```dax
Formatação Condição % Ticket Médio YoY =
VAR vAtual = [Ticket Médio]
VAR vAnterior = [Ticket Médio LY]
VAR vPerc = DIVIDE( vAtual-vAnterior, vAnterior)
RETURN
SWITCH(
    TRUE(),
    vPerc > 0 , "Green",
    vPerc < 0 , "Red",
    "Grey"
)
```

**Ícone Condição Meta Região**
```dax
Ícone Condição Meta Região =
IF(
    [Custo Sobre Faturamento] > [Meta], 
    "🔴",   // Representa a cor vermelha
    "🟢"    // Representa a cor verde
)
```

**Ícone Condição Ocupação**
```dax
Ícone Condição Ocupação =
IF(
    [% Ocupação] >= 0.8,
    "🟩",
    "🟥"
)
```

**Icone SLA**
```dax
Icone SLA =
IF(
    [% SLA Entrega] >= 1,
    "✅",
    "🚩"
)
```

**Peso Mes**
```dax
Peso Mes =
VAR UltimaData = MAX(fOrdemDeCarga[DT_RETORNO])
VAR AnoUltimaData = YEAR(UltimaData)
VAR MesUltimaData = MONTH(UltimaData)
VAR PesoDoMes =
    CALCULATE(
        [PESO BRUTO],
        YEAR('dCalendário'[Data]) = AnoUltimaData &&
        MONTH('dCalendário'[Data]) = MesUltimaData
    )
RETURN
PesoDoMes
```

**TESTE** · formato: `0`
```dax
TESTE =
COUNT(fValorFrete[ORDEMCARGA])
```

### Auxiliar (8)

**Contagem Tabela fOrdemCarga** · formato: `#,0`
```dax
Contagem Tabela fOrdemCarga =
DISTINCTCOUNT(fOrdemDeCarga[ORDEM_DE_CARGA])
```

**Custo de Frete Mes**
```dax
Custo de Frete Mes =
VAR UltimaData = MAX(fValorFrete[DTRETORNO])
VAR AnoUltimaData = YEAR(UltimaData)
VAR MesUltimaData = MONTH(UltimaData)
VAR CustoDoMes =
    CALCULATE(
        [Total Despesas],
        YEAR('dCalendário'[Data]) = AnoUltimaData &&
        MONTH('dCalendário'[Data]) = MesUltimaData
    )
RETURN
CustoDoMes
```

**Custo Sobre Fat Região** · formato: `0.00`
```dax
Custo Sobre Fat Região =
DIVIDE([Total Despesas], [Valor total NF])
```

**Despesa ALL**
```dax
Despesa ALL =
CALCULATE(
    [Total Despesas],
    ALLSELECTED('dRegião'[REGIAO]),
    ALLSELECTED(dTiposDeEntrega[TIPO_DE_ENTREGA]),
    ALLSELECTED('dVeículos'[ESPECIETIPO]),
    ALLSELECTED(dTransportadoras[PARCEIRO]),
    ALLSELECTED('dCalendário'[Dia/Mes]),
    ALLSELECTED('dCalendário'[Mês Abrev])
)
```

**Dobro Meta**
```dax
Dobro Meta =
[Meta] * 2
```

**Meta** · formato: `0.00%;-0.00%;0.00%`
```dax
Meta =
VAR VlrMeta = SUM(fOrdemDeCarga[VlrMeta])
VAR DivMeta = DIVIDE(VlrMeta, [Valor total NF])
RETURN
DivMeta
```

**Meta Despesas** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Meta Despesas =
[Valor total NF] * [Meta]
```

**Rateio Frete por Peso**
```dax
Rateio Frete por Peso =
[% PESO] * [Total Despesas]
```
