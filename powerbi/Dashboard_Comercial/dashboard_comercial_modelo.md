# Modelo de Dados — Dashboard Comercial (Power BI)

Documentação técnica do modelo semântico deste projeto: tabelas, relacionamentos e medidas DAX, extraídas diretamente do `.pbix` via DMVs do modelo tabular.

## Tabelas do modelo

| Tabela | Tipo | Colunas | Origem |
|---|---|---|---|
| `FVENDAS` | Fato | 25 | Oracle (ERP) |
| `FPRAZO_RECEB` | Fato | 11 | Oracle (ERP) |
| `FMETAS_VEND` | Fato | 10 | Oracle (ERP) |
| `FMETAS_CORP` | Fato | 8 | Oracle (ERP) |
| `fMetaCarteira` | Fato | 5 | Oracle (ERP) |
| `dCalendario` | Dimensão | 10 | Power Query (calculada) |
| `DPRODUTO` | Dimensão | 21 | Oracle (ERP) |
| `DPARCEIRO` | Dimensão | 11 | Oracle (ERP) |
| `DVENDEDOR` | Dimensão | 5 | Oracle (ERP) |
| `dSegmentoUnidade` | Dimensão | 6 | Oracle (ERP) |
| `DCLASSIFICACAO` | Dimensão | 2 | Oracle (ERP) |
| `DCR` | Dimensão | 2 | Oracle (ERP) |
| `Unidade de Negócio SF` | Dimensão | 8 | Oracle (ERP) |
| `ClientesComFaturamento` | Tabela calculada (DAX) | 2 | Derivada no modelo |
| `Cor Faturamento vs Qtd` | Tabela calculada (DAX) | 3 | Derivada no modelo |
| `Distribuicao Frequencia` | Tabela calculada (DAX) | 5 | Derivada no modelo |
| `Faturamento por Cliente` | Tabela calculada (DAX) | 2 | Derivada no modelo |
| `Frequencia de compras` | Tabela calculada (DAX) | 5 | Derivada no modelo |
| `_Calendário` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Dados_1` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Dados_2` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Dados_3` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Dimensões_1` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Disp_Legenda` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Disp_X` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Disp_Y` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Linha_Hist` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Margem` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Margem_Ultimo_Mes` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Tela_Produtos` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Ticket Médio` | Field parameter / auxiliar de visual | 3 | Criada no modelo |

## Relacionamentos

| De | Coluna | Cardinalidade | Para | Coluna | Ativo | Filtro |
|---|---|---|---|---|---|---|
| `fMetaCarteira` | CR | *:1 | `DCR` | CODCENCUS | Sim | Único |
| `fMetaCarteira` | Vendedor | *:1 | `DVENDEDOR` | CODVEND | Sim | Único |
| `FMETAS_CORP` | CODCENCUS | *:1 | `DCR` | CODCENCUS | Sim | Único |
| `FMETAS_CORP` | DATAINICIAL | *:1 | `dCalendario` | Data | Sim | Único |
| `FMETAS_VEND` | CODCENCUSPAD | *:1 | `DCR` | CODCENCUS | Sim | Único |
| `FMETAS_VEND` | CODVEND | *:1 | `DVENDEDOR` | CODVEND | Sim | Único |
| `FMETAS_VEND` | DATAINICIAL | *:1 | `dCalendario` | Data | Sim | Único |
| `FPRAZO_RECEB` | CODCENCUS | *:1 | `DCR` | CODCENCUS | Sim | Único |
| `FPRAZO_RECEB` | CODPARC | *:1 | `DPARCEIRO` | CODPARC | Sim | Único |
| `FPRAZO_RECEB` | CODVEND | *:1 | `DVENDEDOR` | CODVEND | Sim | Único |
| `FPRAZO_RECEB` | DTNEG | *:1 | `dCalendario` | Data | Sim | Único |
| `FVENDAS` | CODCENCUS | *:1 | `DCR` | CODCENCUS | Sim | Único |
| `FVENDAS` | CODPARC | *:1 | `DPARCEIRO` | CODPARC | Sim | Único |
| `FVENDAS` | CODPROD | *:1 | `DPRODUTO` | CODPROD | Sim | Único |
| `FVENDAS` | CODVEND | *:1 | `DVENDEDOR` | CODVEND | Sim | Único |
| `FVENDAS` | DTMOV | *:1 | `dCalendario` | Data | Sim | Único |
| `FVENDAS` | IDSegmentoCR | *:1 | `dSegmentoUnidade` | IDSegmentoCR | Sim | Único |
| `Unidade de Negócio SF` | Classificação | *:1 | `DCLASSIFICACAO` | OPCAO | Sim | Único |
| `Unidade de Negócio SF` | CODCENCUS | *:1 | `DCR` | CODCENCUS | Sim | Único |
| `Unidade de Negócio SF` | CODPARC | *:1 | `DPARCEIRO` | CODPARC | Sim | Único |
| `Unidade de Negócio SF` | CODVEND | *:1 | `DVENDEDOR` | CODVEND | Sim | Único |
| `Unidade de Negócio SF` | IDSegmentoCR | *:1 | `dSegmentoUnidade` | IDSegmentoCR | Sim | Único |

## Medidas DAX por pasta

### KPI's Comercial (9)

**$MC** · formato: `#,0`
```dax
$MC =
VAR VALOR = 
COALESCE(
    CALCULATE(SUM(fVendas[MC]),
    fVendas[TIPMOV] <> "P"),
    0)
RETURN IF(Valor > 0, Valor, BLANK())
```

**$MC (0)** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
$MC (0) =
CALCULATE(SUM(fVendas[MC]),
    fVendas[TIPMOV] <> "P")
```

**%MC** · formato: `0.00%;-0.00%;0.00%`
```dax
%MC =
VAR VALOR = COALESCE(DIVIDE([$MC], [Faturamento]),0)
RETURN IF(Valor > 0, Valor, BLANK())
```

**%MC (0)** · formato: `0.00%;-0.00%;0.00%`
```dax
%MC (0) =
DIVIDE([$MC (0)], [Faturamento (0) Tipo Mov V e D])
```

**Faturamento** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Faturamento =
VAR Valor = 
COALESCE(
    CALCULATE(SUM(fVendas[VLRFATUR]),
    fVendas[TIPMOV] <> "P"),
    0)
RETURN IF(Valor > 0, Valor, BLANK())
```

**Faturamento (0) Tipo Mov V e D** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Faturamento (0) Tipo Mov V e D =
COALESCE(
    CALCULATE(
        SUM(fVendas[VLRFATUR]),
         fVendas[TIPMOV] <> "P"),
         0)
```

**Positivacao** · formato: `#,0`
```dax
Positivacao =
CALCULATE (
    DISTINCTCOUNT ( dPARCEIRO[CODPARCMATRIZ] ),
    FILTER (
        fVendas,
        fVendas[TIPMOV] <> "P"
            && fVendas[TIPMOV] <> "D"
    )
)
```

**Positivação Acum** · formato: `#,0`
```dax
Positivação Acum =
CALCULATE(
    [Positivacao],
    DATESYTD(dCalendario[Data])
)
```

**Prazo**
```dax
Prazo =
COALESCE(DIVIDE([Fator Prazo Realizado], [Vlr Desdobramento Prazo]), 0)
```

### Meta (21)

**Fator Meta Prazo CR**
```dax
Fator Meta Prazo CR =
SUM(FMETAS_CORP[FATOR])
```

**Fator Meta Prazo Vendedor**
```dax
Fator Meta Prazo Vendedor =
SUM(FMETAS_VEND[FATOR_META_PRAZO])
```

**Meta $ MC Vendedor** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Meta $ MC Vendedor =
SUM(FMETAS_VEND[VLRMARGEMCONTRIB])
```

**Meta $MC CR** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Meta $MC CR =
SUM(FMETAS_CORP[VLRMARGEMCONTRIB])
```

**Meta $MC Vendedor**
```dax
Meta $MC Vendedor =
SUM(FMETAS_VEND[VLRMARGEMCONTRIB])
```

**Meta % MC Vendedor** · formato: `0.00%;-0.00%;0.00%`
```dax
Meta % MC Vendedor =
DIVIDE([Meta $ MC Vendedor], [Meta Faturamento Vendedor])
```

**Meta Diluida**
```dax
Meta Diluida =
SUM(FMETAS_CORP[FATURAMENTO]) * [Fator Meta CR]
```

**Meta Dinâmica $MC** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Meta Dinâmica $MC =
COALESCE(IF(
    ISFILTERED(dVendedor[NOME]) || ISFILTERED(dVendedor[EQUIPE]),
    CALCULATE(SUM(FMETAS_VEND[VLRMARGEMCONTRIB])),
    CALCULATE(SUM(FMETAS_CORP[VLRMARGEMCONTRIB]))
),0)
```

**Meta Dinâmica %MC** · formato: `0.00%;-0.00%;0.00%`
```dax
Meta Dinâmica %MC =
COALESCE(IF(
    ISFILTERED(dVendedor[NOME]) || ISFILTERED(dVendedor[EQUIPE]),
    CALCULATE(DIVIDE([Meta $MC Vendedor], [Meta Faturamento Vendedor])),
    CALCULATE(DIVIDE([Meta $MC CR], [Meta FAT CR]))
),0)
```

**Meta Dinâmica FAT** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Meta Dinâmica FAT =
COALESCE(IF(
    ISFILTERED(dVendedor[NOME]) || ISFILTERED(dVendedor[EQUIPE]),
    CALCULATE(SUM(FMETAS_VEND[FATURAMENTO])),
    CALCULATE(SUM(FMETAS_CORP[FATURAMENTO]))
),0)
```

**Meta FAT CR**
```dax
Meta FAT CR =
SUM(FMETAS_CORP[FATURAMENTO])
```

**Meta Faturamento Vendedor** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Meta Faturamento Vendedor =
SUM(FMETAS_VEND[FATURAMENTO])
```

**Meta Margem Produto**
```dax
Meta Margem Produto =
SELECTEDVALUE(fVendas[MARGEM_TIPO_PROD])
```

**Meta Média Diaria Fat.** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Meta Média Diaria Fat. =
DIVIDE([Meta Faturamento Vendedor], [Dias Úteis do Mês])
```

**Meta Positivação Acum**
```dax
Meta Positivação Acum =
CALCULATE(
    [Meta Positivados CR],
    DATESYTD(dCalendario[Data])
)
```

**Meta Positivação Vendedor** · formato: `#,0`
```dax
Meta Positivação Vendedor =
SUM(FMETAS_VEND[QTDPOSITIVADOS])
```

**Meta Positivados CR** · formato: `#,0`
```dax
Meta Positivados CR =
COALESCE(SUM(FMETAS_CORP[METAPOSITIVADOS]), 0)
```

**Meta Prazo CR**
```dax
Meta Prazo CR =
COALESCE(DIVIDE([Fator Meta Prazo CR], [Meta FAT CR]), 0)
```

**Meta Prazo Vendedor**
```dax
Meta Prazo Vendedor =
DIVIDE([Fator Meta Prazo Vendedor], [Meta Faturamento Vendedor])
```

**Meta Vendedor $MC**
```dax
Meta Vendedor $MC =
SUM(FMETAS_VEND[VLRMARGEMCONTRIB])
```

**Meta Vendedor FAT**
```dax
Meta Vendedor FAT =
SUM(FMETAS_VEND[FATURAMENTO])
```

### Carteira (9)

**% carteira positivada** · formato: `0%;-0%;0%`
```dax
% carteira positivada =
DIVIDE([Positivacao], [Qtd. Clientes Carteira])
```

**% Montagem Carteira** · formato: `0.00%;-0.00%;0.00%`
```dax
% Montagem Carteira =
DIVIDE([Qtd. Clientes Carteira], [Meta Carteira], 0)
```

**Aux Data ult compra** · formato: `General Date`
```dax
Aux Data ult compra =
CALCULATE (
    MAX ( fVendas[DTMOV] ),
    FILTER (
        fVendas,
        fVendas[TIPMOV] = "V"
    )
)
```

**Meta Carteira** · formato: `0`
```dax
Meta Carteira =
COALESCE(
    SUM(fMetaCarteira[meta_carteira]), 0)
```

**Meta Carteira > 0** · formato: `0`
```dax
Meta Carteira > 0 =
VAR vTemMeta = [Meta Carteira] 
VAR vTemCli = [Qtd. Clientes Carteira] > 0

RETURN
SWITCH(
    TRUE(),
    vTemCli, vTemMeta,
    0)
```

**Meta Ticket Médio** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Meta Ticket Médio =
AVERAGE(fMetaCarteira[meta_ticket_medio])
```

**Potencial de Venda** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Potencial de Venda =
SUM('Unidade de Negócio SF'[Potencial])
```

**Qtd. Clientes Carteira** · formato: `#,0`
```dax
Qtd. Clientes Carteira =
COUNT('Unidade de Negócio SF'[CodParc])
```

**Total Clientes Segmento** · formato: `#,0`
```dax
Total Clientes Segmento =
COUNT('Unidade de Negócio SF'[IDSegmentoCR])
```

### YoY e MoM (12)

**$MC Último Mês**
```dax
$MC Último Mês =
VAR UltimaData = 
    CALCULATE(
        MAX(fVendas[DTMOV]),
        ALL(fVendas)
    )
VAR UltimoAno = YEAR(UltimaData)
VAR UltimoMes = MONTH(UltimaData)
VAR MCClasseNoUltimoMes =
    CALCULATE(
        [$MC],
        FILTER(
            fVendas,
            YEAR(fVendas[DTMOV]) = UltimoAno &&
            MONTH(fVendas[DTMOV]) = UltimoMes &&
            fVendas[TIPMOV] IN {"V", "D"}
        )
    )
RETURN
COALESCE(MCClasseNoUltimoMes, 0)
```

**% MoM Faturamento** · formato: `0.0%;-0.0%;0.0%`
```dax
% MoM Faturamento =
VAR FATATUAL = [Faturamento]
VAR LM = 
    CALCULATE(
        [Faturamento],
        PREVIOUSMONTH(
            dCalendario[Data]
        )
    )
VAR VARIACAO = FATATUAL - LM
VAR PERCVARIACAO = DIVIDE(VARIACAO, LM, 0)
RETURN 
PERCVARIACAO
```

**% YoY $MC** · formato: `0%;-0%;0%`
```dax
% YoY $MC =
VAR MCATUAL = [$MC]
VAR LY = 
    CALCULATE(
        [$MC],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = MCATUAL - LY
RETURN 
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY $Ticket Med. Cli.** · formato: `0%;-0%;0%`
```dax
% YoY $Ticket Med. Cli. =
VAR TCKCLIATUAL = [Ticket Médio Cliente]
VAR LY = 
    CALCULATE(
        [Ticket Médio Cliente],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = TCKCLIATUAL - LY
RETURN 
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY $Ticket Med. Ped.** · formato: `0%;-0%;0%`
```dax
% YoY $Ticket Med. Ped. =
VAR TCKPEDATUAL = [Ticket Médio Pedido]
VAR LY = 
    CALCULATE(
        [Ticket Médio Pedido],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = TCKPEDATUAL - LY
RETURN 
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY %MC** · formato: `0%;-0%;0%`
```dax
% YoY %MC =
VAR MCATUAL = [%MC]
VAR LY = 
    CALCULATE(
        [%MC],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = MCATUAL - LY
RETURN 
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY Faturamento** · formato: `0%;-0%;0%`
```dax
% YoY Faturamento =
VAR FATATUAL = [Faturamento]
VAR LY = 
    CALCULATE(
        [Faturamento],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = FATATUAL - LY
RETURN 
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY Tipo Margem Selecionada** · formato: `0%;-0%;0%`
```dax
% YoY Tipo Margem Selecionada =
VAR MCATUAL = [M | Switch Tipo Margem]
VAR LY = 
    CALCULATE(
        [M | Switch Tipo Margem],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = MCATUAL - LY
RETURN 
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**% YoY Tipo Ticket Selecionado** · formato: `0%;-0%;0%`
```dax
% YoY Tipo Ticket Selecionado =
VAR TCATUAL = [T | Switch Tipo Ticket]
VAR LY = 
    CALCULATE(
        [T | Switch Tipo Ticket],
        SAMEPERIODLASTYEAR(
            dCalendario[Data]
        )
    )
VAR VARIACAO = TCATUAL - LY
RETURN 
COALESCE(DIVIDE(VARIACAO, LY), "-")
```

**%MC ÚltimoMes** · formato: `0.0%;-0.0%;0.0%`
```dax
%MC ÚltimoMes =
COALESCE(DIVIDE([$MC Último Mês], [Fat Último Mês]),0)
```

**MoM Faturamento** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
MoM Faturamento =
VAR FATATUAL = [Faturamento (0) Tipo Mov V e D]

RETURN  
    CALCULATE(
        [Faturamento (0) Tipo Mov V e D],
        PREVIOUSMONTH(
            dCalendario[Data]
        )
    )
```

**Vs Ano Ant.**
```dax
Vs Ano Ant. =
"vs. "&COALESCE(
    SELECTEDVALUE(dCalendario[Ano]) - 1, "-"
)
```

### Dias (3)

**Dias Úteis do Mês** · formato: `0`
```dax
Dias Úteis do Mês =
VAR DiasMes =
    COUNTROWS ( dCalendario )

VAR FimDeSemana =
    CALCULATE (
        COUNTROWS ( dCalendario ),
        FILTER (
            dCalendario,
            dCalendario[Dia da Semana] IN { "Sáb", "Dom" }
        )
    )

RETURN
DiasMes - FimDeSemana
```

**Dias Úteis Passados** · formato: `0`
```dax
Dias Úteis Passados =
VAR Hoje = TODAY() -1  --considera até o dia anterior
VAR PrimeiroDiaMes = DATE( YEAR(Hoje), MONTH(Hoje), 1 )
RETURN
COALESCE(
CALCULATE(
    COUNTROWS( dCalendario ),
    FILTER(
        dCalendario,
        dCalendario[Data] >= PrimeiroDiaMes
        && dCalendario[Data] <= Hoje
        && dCalendario[Dia da Semana] <> "Sáb"
        && dCalendario[Dia da Semana] <> "Dom"
    )
), [Dias Úteis do Mês]
)
```

**Dias uteis restantes** · formato: `0`
```dax
Dias uteis restantes =
[Dias Úteis do Mês] - [Dias Úteis Passados]
```

### Storytelling (37)

**% $ MC Realizada** · formato: `0.00%;-0.00%;0.00%`
```dax
% $ MC Realizada =
DIVIDE([$MC (0)], [Meta Dinâmica $MC])
```

**% Faturamento Realizado** · formato: `0.00%;-0.00%;0.00%`
```dax
% Faturamento Realizado =
DIVIDE([Faturamento (0) Tipo Mov V e D], [Meta Dinâmica FAT])
```

**% MC Realizado** · formato: `0.00%;-0.00%;0.00%`
```dax
% MC Realizado =
DIVIDE([%MC (0)], [Meta Dinâmica %MC])
```

**% Positivação Realizado** · formato: `0.00%;-0.00%;0.00%`
```dax
% Positivação Realizado =
DIVIDE([Positivação Acum], [Meta Positivação Acum])
```

**% Prazo Realizado** · formato: `0.00%;-0.00%;0.00%`
```dax
% Prazo Realizado =
DIVIDE([Meta Prazo Vendedor], [Prazo])
```

**Condição Fat x Meta** · formato: `0`
```dax
Condição Fat x Meta =
IF(
    [Faturamento] >= [Fator Meta CR],
    1,
    2
)
```

**Cor da Métrica 1**
```dax
Cor da Métrica 1 =
SWITCH(
    SELECTEDVALUE(_Dados_1[_Dados Campos]),
    NAMEOF('Medida'[Faturamento]), "#00438A",     
    NAMEOF('Medida'[%MC]), "#069167",
    NAMEOF('Medida'[$MC]), "#069167",
    NAMEOF('Medida'[Ticket Médio Cliente]), "#4796DF",
    NAMEOF('Medida'[Ticket Médio Pedido]), "#4796DF",
    "#000000"
)
```

**Cor da Métrica 2**
```dax
Cor da Métrica 2 =
SWITCH(
    SELECTEDVALUE(_Dados_2[_Dados_2 Campos]),
    NAMEOF('Medida'[Faturamento]), "#00438A",       
    NAMEOF('Medida'[%MC]), "#069167",
    NAMEOF('Medida'[$MC]), "#069167",
    NAMEOF('Medida'[Ticket Médio Cliente]), "#4796DF",
    NAMEOF('Medida'[Ticket Médio Pedido]), "#4796DF",
    "#000000"
)
```

**Cor da Métrica 3**
```dax
Cor da Métrica 3 =
SWITCH(
    SELECTEDVALUE(_Dados_3[_Dados_3 Campos]),
    NAMEOF('Medida'[Faturamento]), "#00438A",       
    NAMEOF('Medida'[%MC]), "#069167",
    NAMEOF('Medida'[$MC]), "#069167",
    NAMEOF('Medida'[Ticket Médio Cliente]), "#4796DF",
    NAMEOF('Medida'[Ticket Médio Pedido]), "#4796DF",
    "#000000"
)
```

**DEBUG FatContexto Produto**
```dax
DEBUG FatContexto Produto =
[Faturamento]
```

**DEBUG Margem**
```dax
DEBUG Margem =
[%MC]
```

**Desvio % MC** · formato: `0.00%;-0.00%;0.00%`
```dax
Desvio % MC =
[Meta Dinâmica %MC] - [%MC]
```

**Desvio Faturamento** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Desvio Faturamento =
[Meta Dinâmica FAT] - [Faturamento (0) Tipo Mov V e D]
```

**Desvio Positivação** · formato: `#,0`
```dax
Desvio Positivação =
[Meta Positivação Acum] - [Positivação Acum]
```

**Desvio Prazo** · formato: `0.00`
```dax
Desvio Prazo =
[Meta Prazo Vendedor] - [Prazo]
```

**Farol $MC x Meta**
```dax
Farol $MC x Meta =
IF(
    [$MC] >= [Meta Dinâmica $MC],
    "🟢",
    "🔴"
)
```

**Farol %MC x Meta**
```dax
Farol %MC x Meta =
IF(
    [%MC] >= [Meta Dinâmica %MC],
    "🟢",
    "🔴"
)
```

**Farol Fat x Meta**
```dax
Farol Fat x Meta =
IF(
    [Faturamento] >= [Meta Dinâmica FAT],
    "🟢",
    "🔴"
)
```

**Farol Margem x Meta**
```dax
Farol Margem x Meta =
IF(
    [%MC] >= MAX(fVendas[MARGEM_TIPO_PROD]) / 100,
    "🟢",
    "🔴"
)
```

**FAT ALL** · formato: `0%;-0%;0%`
```dax
FAT ALL =
VAR FatContexto = [Faturamento]
VAR FatAll =
    CALCULATE(
        [Faturamento],
        ALL(dProduto[COMPRADOR])
    )
VAR FatPercent = DIVIDE(FatContexto, FatAll)
RETURN
FatPercent
```

**FAT ALL VEND_CLASSE**
```dax
FAT ALL VEND_CLASSE =
SWITCH(
    TRUE(),

    // Linha de classe: mostra o FAT LM da vendedora
    ISINSCOPE(dProduto[DESCRCLASSE]),
    CALCULATE(
        [FAT LM],
        REMOVEFILTERS(dProduto[DESCRCLASSE])
    ),

    // Linha da vendedora: mostra o total da unidade (sem filtro da classe nem da vendedora)
    ISINSCOPE(dVendedor[NOME]),
    CALCULATE(
        [FAT LM],
        REMOVEFILTERS(dProduto[DESCRCLASSE]),
        REMOVEFILTERS(dVendedor[NOME])
    ),

    // Para outras linhas (total, unidade): mantém o FAT LM original
    [FAT LM]
)
```

**FAT LM**
```dax
FAT LM =
VAR TemUmMesSelecionado = HASONEVALUE(dCalendario[Mês Abrev]) && HASONEVALUE(dCalendario[Ano])
RETURN 
    IF(
        TemUmMesSelecionado,
        CALCULATE(
            [Faturamento],
            PREVIOUSMONTH(dCalendario[Data])
        ),
        CALCULATE(
            [Faturamento],
            PREVIOUSYEAR(dCalendario[Data])
        )
    )
```

**Fat Último Mês**
```dax
Fat Último Mês =
VAR UltimaData = 
    CALCULATE(
        MAX(fVendas[DTMOV]),
        ALL(fVendas)
    )
VAR UltimoAno = YEAR(UltimaData)
VAR UltimoMes = MONTH(UltimaData)
VAR FatClasseNoUltimoMes =
    CALCULATE(
        SUM(fVendas[VLRFATUR]),
        FILTER(
            fVendas,
            YEAR(fVendas[DTMOV]) = UltimoAno &&
            MONTH(fVendas[DTMOV]) = UltimoMes &&
            fVendas[TIPMOV] IN {"V", "D"}
        )
    )
RETURN
COALESCE(FatClasseNoUltimoMes, 0)
```

**Fator Meta CR** · formato: `0.00%;-0.00%;0.00%`
```dax
Fator Meta CR =
VAR FAT = [FAT LM]
VAR FATALL = [FAT ALL VEND_CLASSE]
VAR FATOR = DIVIDE(FAT, FATALL)
RETURN
FATOR
```

**Faturamento por Cliente**
```dax
Faturamento por Cliente =
SUMX(
    SUMMARIZE(fVendas, fVendas[CODPARC], "FaturamentoCliente", SUM(fVendas[VLRFATUR])),
    [FaturamentoCliente]
)
```

**id $ MC x Meta**
```dax
id $ MC x Meta =
VAR vPerc = DIVIDE([$MC (0)], [Meta Dinâmica $MC])
VAR vID = SWITCH(
                TRUE(), vPerc >= 1 , "1",
                "0")
RETURN 
vID
```

**id % Faturamento x Meta**
```dax
id % Faturamento x Meta =
VAR vPerc = DIVIDE([Faturamento (0) Tipo Mov V e D], [Meta Dinâmica FAT])
VAR vID = SWITCH(
                TRUE(), vPerc >= 1 , "1",
                "0")
RETURN 
vID
```

**id % MC x Meta**
```dax
id % MC x Meta =
VAR vPerc = DIVIDE([%MC (0)], [Meta Dinâmica %MC])
VAR vID = SWITCH(
                TRUE(), vPerc >= 1 , "1",
                "0")
RETURN 
vID
```

**Indicador Faturamento**
```dax
Indicador Faturamento =
VAR FaturamentoProj = [Faturamento Projetado]
VAR MetaVendedor    = [Meta Faturamento Vendedor]
RETURN
    IF(
        FaturamentoProj >= MetaVendedor,
        "✅",
        "⚠️" 
    )
```

**Indicador Ticket Médio**
```dax
Indicador Ticket Médio =
VAR TicketMedioCliente = [Ticket Médio Cliente (0)]
VAR MetaVendedor    = [Meta Ticket Médio]
RETURN
    IF(
        TicketMedioCliente >= MetaVendedor,
        "✅",
        "⚠️" 
    )
```

**M | Switch Tipo Margem**
```dax
M | Switch Tipo Margem =
SWITCH(
    SELECTEDVALUE(_Margem[_Margem Pedido]),
    0,[%MC],
    1,[$MC])
```

**Margem Acima Meta** · formato: `0`
```dax
Margem Acima Meta =
IF([%MC] >= MAX(fVendas[MARGEM_TIPO_PROD]) / 100, 1, 0)
```

**Medida**
```dax
Medida =

```

**Texto dinâmico fat MoM**
```dax
Texto dinâmico fat MoM =
VAR Titulo = 
    SWITCH(TRUE(),
    [% MoM Faturamento] > 0, "Melhora de: ",
    [% MoM Faturamento] < 0, "Piora de: ",
    "Sem variação"
    )
RETURN Titulo
```

**Texto Dinamico Ticket Médio**
```dax
Texto Dinamico Ticket Médio =
VAR vSelecionado = SELECTEDVALUE('_Ticket Médio'[Ticket Médio Pedido], 0) 

RETURN 
   SWITCH(
             vSelecionado,
             0, "Ticket Cliente",
             1, "Ticket Pedido"
   )
```

**Texto Faturamento Dinâmico**
```dax
Texto Faturamento Dinâmico =
VAR vDesvio = [Desvio Faturamento]
VAR vAtingiuMeta = [id % Faturamento x Meta]
RETURN
"O que representa "
& FORMAT(vDesvio, "R$ #,##0")
& " "
& IF(
    vAtingiuMeta = "1",
    "a mais em relação a meta. 📈",
    "a menos em relação a meta. 📉"
)
```

**Texto Margem Dinâmico**
```dax
Texto Margem Dinâmico =
VAR vDesvio = ABS([Desvio % MC])
VAR vAtingiuMeta = [id % MC x Meta]
RETURN
"O que representa "
& FORMAT(vDesvio, "0#.#0%")
& " "
& IF(
    vAtingiuMeta = "1",
    "a mais em relação a meta. 📈",
    "a menos em relação a meta. 📉"
)
```

### Auxiliar (23)

**% Fat. Projetado vs Meta Fat.** · formato: `0.00%;-0.00%;0.00%`
```dax
% Fat. Projetado vs Meta Fat. =
DIVIDE([Faturamento projetado], [Meta Faturamento Vendedor])
```

**% Ticket Médio Ideal Realizado** · formato: `0.00%;-0.00%;0.00%`
```dax
% Ticket Médio Ideal Realizado =
DIVIDE([Ticket Médio Cliente (0)], [Meta Ticket Médio])
```

**Fator Prazo Realizado**
```dax
Fator Prazo Realizado =
SUMX(
    FPRAZO_RECEB,
    FPRAZO_RECEB[VLRDESDOB] * FPRAZO_RECEB[PRAZO] * IF( FPRAZO_RECEB[TIPMOV] = "D", -1, 1 )
)
```

**Faturamento médio realizado** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Faturamento médio realizado =
DIVIDE([Faturamento (0) Tipo Mov V e D], [Dias Úteis Passados])
```

**Faturamento projetado** · formato: `"R$"\ #,0.00;-"R$"\ #,0.00;"R$"\ #,0.00`
```dax
Faturamento projetado =
[Faturamento (0) Tipo Mov V e D] + ([Faturamento médio realizado] * [Dias uteis restantes])
```

**Filtro Vendedor Cliente** · formato: `0`
```dax
Filtro Vendedor Cliente =
VAR vTemCli = [Qtd. Clientes Carteira] > 0
VAR vTemMeta = [Meta Carteira] > 0

RETURN
SWITCH(
    TRUE(),
    vTemCli || vTemMeta, 1,
    0)
```

**Filtro Vendedor Fat** · formato: `0`
```dax
Filtro Vendedor Fat =
VAR vTemFat = [Faturamento (0) Tipo Mov V e D] > 0
VAR vTemMeta = [Meta Faturamento Vendedor] > 0

RETURN
SWITCH(
    TRUE(),
    vTemFat || vTemMeta, 1,
    0)
```

**Média SKU Por Cliente** · formato: `0.0`
```dax
Média SKU Por Cliente =
AVERAGEX(
    FILTER(
        VALUES(DPARCEIRO[CODPARC]),
        [SKUs vendidos] > 0
    ),
    [SKUs vendidos]
)
```

**QTD VENDIDA** · formato: `#,0`
```dax
QTD VENDIDA =
SUM(fVendas[QTD_TOTAL])
```

**Qtd. clientes Bruta** · formato: `0`
```dax
Qtd. clientes Bruta =
DISTINCTCOUNT(fVendas[CODPARC])
```

**Qtd. Clientes Líquida** · formato: `0`
```dax
Qtd. Clientes Líquida =
CALCULATE(
        [Qtd. clientes Bruta],
        fVendas[TIPMOV] = "V"
    )
```

**Qtd. pedidos Bruta** · formato: `0`
```dax
Qtd. pedidos Bruta =
DISTINCTCOUNT(fVendas[NUNOTA])
```

**Qtd. Pedidos Líquida** · formato: `#,0`
```dax
Qtd. Pedidos Líquida =
CALCULATE(
        [Qtd. pedidos Bruta],
        fVendas[TIPMOV] = "V"
    )
```

**Recorrencia** · formato: `0`
```dax
Recorrencia =
SUM('Distribuicao Frequencia'[QtdClientes])



-------------------------------------------------------------------------------------------
--VAR DataFim =
--    CALCULATE( MAX( fVendas[DTMOV] ), ALL( fVendas ) )
--VAR Periodo12M =
--    DATESINPERIOD( dCalendario[Data], DataFim, -12, MONTH )
--/* Vendas no período (usa relação Calendario -> fVendas).
--   Se você NÃO tiver relação, eu deixo abaixo a versão alternativa. */
--VAR Vendas12 =
--    CALCULATETABLE( fVendas, KEEPFILTERS( Periodo12M ) )
--
--VAR ClientesPorMes =
--    DISTINCT(
--        SELECTCOLUMNS(
--            Vendas12,
--            "Cod", [CodMatrizVenda],
--            "AnoMes", FORMAT( [DTMOV], "YYYYMM" )
--        )
--    )
--RETURN
--    COUNTROWS( ClientesPorMes )
```

**Segmento Visível** · formato: `0`
```dax
Segmento Visível =
VAR vCentroSelecionado =
    SELECTEDVALUE ( DCR[CODCENCUS] )

VAR vTemCR =
    CALCULATE (
        COUNTROWS ( 'Unidade de Negócio SF' ),
        'Unidade de Negócio SF'[CodCenCus] = vCentroSelecionado
    )

VAR vPositivado =
    CALCULATE (
        [Positivacao]
    )

RETURN
IF (
    vTemCR > 0
        || vPositivado > 0,
    1,
    0
)
```

**SKUs vendidos** · formato: `#,0`
```dax
SKUs vendidos =
DISTINCTCOUNT(fVendas[CODPROD])
```

**T | Switch Tipo Ticket**
```dax
T | Switch Tipo Ticket =
SWITCH(
    SELECTEDVALUE('_Ticket Médio'[Ticket Médio Pedido]),
    0,[Ticket Médio Cliente],
    1,[Ticket Médio Pedido])
```

**Ticket Médio Cliente** · formato: `#,0`
```dax
Ticket Médio Cliente =
VAR VALOR = COALESCE(DIVIDE(
    [Faturamento],
    [Qtd. Clientes Líquida]
),0)
RETURN IF(Valor > 0, Valor, BLANK())
```

**Ticket Médio Cliente (0)** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Ticket Médio Cliente (0) =
COALESCE(DIVIDE(
    [Faturamento],
    [Qtd. Clientes Líquida]
),0)
```

**Ticket Médio Pedido** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Ticket Médio Pedido =
VAR VALOR = COALESCE(DIVIDE([Faturamento], [Qtd. Pedidos Líquida]),0)
RETURN IF(Valor > 0, Valor, BLANK())
```

**Ticket Médio Pedido (0)** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Ticket Médio Pedido (0) =
COALESCE(DIVIDE([Faturamento], [Qtd. Pedidos Líquida]),0)
```

**Total SKU** · formato: `0`
```dax
Total SKU =
COUNT(dProduto[CODPROD])
```

**Vlr Desdobramento Prazo**
```dax
Vlr Desdobramento Prazo =
SUM(fPrazo_RECEB[VLRDESDOB])
```

### Análise de Pareto (8)

Medidas de apoio a um visual de curva de Pareto (80/20) de produtos, isoladas em tabelas de medidas próprias (`Medidas Pareto` e `Seleção Pareto`).

**`Medidas Pareto` · % Aux FAT Produtos Pareto**
```dax
% Aux FAT Produtos Pareto =
1 - [Valor Parâmetro]
```

**`Medidas Pareto` · % Aux Qtd Produtos Pareto** · formato: `0%;-0%;0%`
```dax
% Aux Qtd Produtos Pareto =
1 - [% Qtd Produtos Pareto]
```

**`Medidas Pareto` · % Pareto P**
```dax
% Pareto P =
VAR ProdutoRanked =
    ADDCOLUMNS(
        ALLSELECTED(dProduto[CODPROD]),
        "@Fat", [Faturamento]
    )

VAR ProdutoComRank =
    ADDCOLUMNS(
        ProdutoRanked,
        "@Rank",
        RANKX(ProdutoRanked, [@Fat], , DESC, DENSE)
    )

VAR RankAtual =
    MAXX(
        FILTER(
            ProdutoComRank,
            dProduto[CODPROD] = SELECTEDVALUE(dProduto[CODPROD])
        ),
        [@Rank]
    )

VAR FatAcumulado =
    SUMX(
        FILTER(ProdutoComRank, [@Rank] <= RankAtual),
        [@Fat]
    )

VAR FatTotal =
    SUMX(ProdutoComRank, [@Fat])

RETURN
DIVIDE(FatAcumulado, FatTotal)
```

**`Medidas Pareto` · % Qtd Produtos Pareto** · formato: `0%;-0%;0%`
```dax
% Qtd Produtos Pareto =
DIVIDE([Qtd Produto % P], DISTINCTCOUNT(fVendas[CODPROD]))
```

**`Medidas Pareto` · Filtro Pareto** · formato: `0`
```dax
Filtro Pareto =
IF([% Pareto P]<=[Valor Parâmetro],1,0)
```

**`Medidas Pareto` · Qtd Produto % P** · formato: `#,0`
```dax
Qtd Produto % P =
CALCULATE(
    COUNTROWS(
        FILTER(ALLSELECTED(dProduto[CODPROD]),
        [% Pareto P] <= [Valor Parâmetro]
        )
    )
)
```

**`Medidas Pareto` · R$ Fat % P**
```dax
R$ Fat % P =
CALCULATE(
    [Faturamento],
    FILTER(
        ALLSELECTED(dProduto[CODPROD]),
        [% Pareto P] <= [Valor Parâmetro])
)
```

**`Seleção Pareto` · Valor Parâmetro** · formato: `0%;-0%;0%`
```dax
Valor Parâmetro =
SELECTEDVALUE('Seleção Pareto'[Parâmetro], 8)
```
