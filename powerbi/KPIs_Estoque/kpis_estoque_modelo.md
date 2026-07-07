# Modelo de Dados — KPIs de Estoque (Power BI)

Documentação técnica do modelo semântico deste projeto: tabelas, relacionamentos e medidas DAX, extraídas diretamente do `.pbix` via DMVs do modelo tabular.

## Tabelas do modelo

| Tabela | Tipo | Colunas | Origem |
|---|---|---|---|
| `F_ESTOQUE` | Fato | 8 | Oracle (ERP) |
| `F_CMV` | Fato | 7 | Oracle (ERP) |
| `FGIRO` | Fato | 10 | Oracle (ERP) |
| `FENTRADAS_TROCA_AUDITORIA` | Fato | 14 | Oracle (ERP) |
| `FSAIDAS_TROCA_AUDITORIA` | Fato | 9 | Oracle (ERP) |
| `FGRUPOS_META` | Fato | 5 | Oracle (ERP) |
| `F_META_TROCA` | Fato | 7 | Oracle (ERP) |
| `D_CALENDARIO` | Dimensão | 9 | Power Query (calculada) |
| `D_PRODUTO` | Dimensão | 12 | Oracle (ERP) |
| `D_GRUPO` | Dimensão | 2 | Derivada de D_PRODUTO |
| `D_COMPRADOR` | Dimensão | 3 | Oracle (ERP) |
| `D_LOCAL` | Dimensão | 3 | Oracle (ERP) |
| `D_MOTIVO_TROCA` | Dimensão | 2 | Oracle (ERP) |
| `D_ORIGEM_TROCA` | Dimensão | 2 | Oracle (ERP) |
| `D_TIPO_SAIDA` | Dimensão | 2 | Oracle (ERP) |
| `_Entradas` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Saídas` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Saldo` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Linha_1` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Linha_2` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Giro Qtd. vs Valor` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Medidas_Audi_VLR` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Medidas_Troca_VLR` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Tipos_Análises` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Hist_Troca` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `_Historico` | Field parameter / auxiliar de visual | 3 | Criada no modelo |
| `Fluxo Estoque` | Field parameter / auxiliar de visual | 2 | Criada no modelo |

## Relacionamentos

| De | Coluna | Cardinalidade | Para | Coluna | Ativo | Filtro |
|---|---|---|---|---|---|---|
| `D_CALENDARIO` | Data | *:1 | `LocalDateTable_f5a31839-ca6d-4290-9961-f221f02ffde6` | Date | Sim | Único |
| `D_PRODUTO` | CODGRUPOPROD | *:1 | `D_GRUPO` | CODGRUPOPROD | Sim | Ambos |
| `F_CMV` | CODLOCALORIG | *:1 | `D_LOCAL` | CODLOCAL | Sim | Único |
| `F_CMV` | CODPROD | *:1 | `D_PRODUTO` | CODPROD | Sim | Único |
| `F_CMV` | CODVEND | *:1 | `D_COMPRADOR` | COD_COMPRADOR | Sim | Único |
| `F_CMV` | DTFATUR | *:1 | `D_CALENDARIO` | Data | Sim | Único |
| `F_ESTOQUE` | COD_COMPRADOR | *:1 | `D_COMPRADOR` | COD_COMPRADOR | Sim | Único |
| `F_ESTOQUE` | CODLOCAL | *:1 | `D_LOCAL` | CODLOCAL | Sim | Único |
| `F_ESTOQUE` | CODPROD | *:1 | `D_PRODUTO` | CODPROD | Sim | Único |
| `F_ESTOQUE` | DTCONTAGEM | *:1 | `D_CALENDARIO` | Data | Sim | Único |
| `F_META_TROCA` | COD_COMPRADOR | *:1 | `D_COMPRADOR` | COD_COMPRADOR | Sim | Único |
| `F_META_TROCA` | Mês | *:1 | `D_CALENDARIO` | Data | Sim | Único |
| `FENTRADAS_TROCA_AUDITORIA` | COD_MOTIVO_TROCA | *:1 | `D_MOTIVO_TROCA` | COD_MOTIVO_TROCA | Sim | Único |
| `FENTRADAS_TROCA_AUDITORIA` | COD_ORIGEM_TROCA | *:1 | `D_ORIGEM_TROCA` | COD_ORIGEM_TROCA | Sim | Único |
| `FENTRADAS_TROCA_AUDITORIA` | CODCOMPRADOR | *:1 | `D_COMPRADOR` | COD_COMPRADOR | Sim | Único |
| `FENTRADAS_TROCA_AUDITORIA` | CODPROD | *:1 | `D_PRODUTO` | CODPROD | Sim | Único |
| `FENTRADAS_TROCA_AUDITORIA` | DTNEG | *:1 | `D_CALENDARIO` | Data | Sim | Único |
| `FENTRADAS_TROCA_AUDITORIA` | LOCALDEST | *:1 | `D_LOCAL` | CODLOCAL | Sim | Único |
| `FGIRO` | CODCOMP | *:1 | `D_COMPRADOR` | COD_COMPRADOR | Sim | Único |
| `FGIRO` | CODLOCAL | *:1 | `D_LOCAL` | CODLOCAL | Sim | Único |
| `FGIRO` | CODPROD | *:1 | `D_PRODUTO` | CODPROD | Sim | Único |
| `FGIRO` | DT_ATUAL | *:1 | `D_CALENDARIO` | Data | Sim | Único |
| `FGIRO` | DT_ULT_VENDA | *:1 | `LocalDateTable_d34406c1-85f4-40ca-a272-fe55985a9313` | Date | Sim | Único |
| `FGRUPOS_META` | Cód Comprador | *:1 | `D_COMPRADOR` | COD_COMPRADOR | Sim | Único |
| `FGRUPOS_META` | CODGRUPOPROD | *:1 | `D_GRUPO` | CODGRUPOPROD | Sim | Único |
| `FGRUPOS_META` | Mês | *:1 | `D_CALENDARIO` | Data | Sim | Único |
| `FSAIDAS_TROCA_AUDITORIA` | COD_TIPO_SAIDA | *:1 | `D_TIPO_SAIDA` | COD_TIPO_SAIDA | Sim | Único |
| `FSAIDAS_TROCA_AUDITORIA` | CODCOMPRADOR | *:1 | `D_COMPRADOR` | COD_COMPRADOR | Sim | Único |
| `FSAIDAS_TROCA_AUDITORIA` | CODPROD | *:1 | `D_PRODUTO` | CODPROD | Sim | Único |
| `FSAIDAS_TROCA_AUDITORIA` | DTENTSAI | *:1 | `D_CALENDARIO` | Data | Sim | Único |
| `FSAIDAS_TROCA_AUDITORIA` | LOCALORIG | *:1 | `D_LOCAL` | CODLOCAL | Sim | Único |

## Medidas DAX por pasta

### Medidas Gerais (15)

**% Entradas** · formato: `0%;-0%;0%`
```dax
% Entradas =
VAR Entradas = [Entradas]
VAR EntradasAll =
    CALCULATE(
        [Entradas],
        ALLSELECTED(D_MOTIVO_TROCA[MOTIVO_TROCA]),
        ALLSELECTED(D_ORIGEM_TROCA[ORIGEM_TROCA]),
        ALLSELECTED(FENTRADAS_TROCA_AUDITORIA[LOCALORIG])

    )
VAR EntradasPercent = DIVIDE(Entradas, EntradasAll)
RETURN
EntradasPercent
```

**% Saldo** · formato: `0%;-0%;0%`
```dax
% Saldo =
VAR SaldoContexto = [Estoque Do Ultimo Dia]
VAR SaldoAll =
    CALCULATE(
        [Estoque Do Ultimo Dia],
        ALLSELECTED(D_COMPRADOR[NOME_COMPRADOR])

    )
VAR SaldoPercent = DIVIDE(SaldoContexto, SaldoAll)
RETURN
SaldoPercent
```

**% Tipo de Saídas** · formato: `0%;-0%;0%`
```dax
% Tipo de Saídas =
VAR Saidas = [Saídas]
VAR SaidasAll =
    CALCULATE(
        [Saídas],
        ALLSELECTED(D_TIPO_SAIDA[TIPO_SAIDA])
    )
VAR SaidasPercent = DIVIDE(Saidas, SaidasAll)
RETURN
SaidasPercent
```

**Autonomia** · formato: `0.0`
```dax
Autonomia =
DIVIDE([Est. Médio Dia Móvel], [CMV Móvel]) * [Valor Periodo]
```

**Autonomia LY**
```dax
Autonomia LY =
DIVIDE([Est. Médio Dia Móvel LM], [CMV Móvel LM]) * [Valor Periodo]
```

**Entradas** · formato: `#,0.00`
```dax
Entradas =
SUM(FENTRADAS_TROCA_AUDITORIA[VLR_COM_ICMS])
```

**Estoque Médio Diário**
```dax
Estoque Médio Diário =
AVERAGEX(
        VALUES(D_CALENDARIO[Data]),
        [Vlr Estoque Bruto]
    )
```

**Qtd distintas de produtos Entradas** · formato: `0`
```dax
Qtd distintas de produtos Entradas =
DISTINCTCOUNT(FENTRADAS_TROCA_AUDITORIA[CODPROD])
```

**Quantidade Entradas** · formato: `#,0`
```dax
Quantidade Entradas =
SUM(FENTRADAS_TROCA_AUDITORIA[QTDNEG])
```

**Quantidade Saídas**
```dax
Quantidade Saídas =
COALESCE(SUM(FSAIDAS_TROCA_AUDITORIA[QTDNEG]), 0)
```

**Quantidade Saldo** · formato: `#,0`
```dax
Quantidade Saldo =
VAR DataMax = MAX(F_ESTOQUE[DTCONTAGEM])
VAR EstoqueDoDia =
    CALCULATE(
        SUM(F_ESTOQUE[QTD_ESTOQUE_BRUTO]),
        D_CALENDARIO[Data] = DataMax
    )
RETURN
EstoqueDoDia
```

**Saídas** · formato: `#,0.00`
```dax
Saídas =
COALESCE(SUM(FSAIDAS_TROCA_AUDITORIA[VALOR_COM_ICMS]), 0)
```

**Sobra do Saldo**
```dax
Sobra do Saldo =
VAR Saldo = [Estoque Do Ultimo Dia]
VAR Entradas = [Entradas]
VAR Saidas = [Saídas]
VAR Liquido = Entradas - Saidas
VAR Sobra = Saldo - Liquido
RETURN
Sobra
```

**Vlr CMV** · formato: `#,0`
```dax
Vlr CMV =
SUM(F_CMV[CMV])
```

**Vlr Estoque Bruto** · formato: `#,0`
```dax
Vlr Estoque Bruto =
SUM(F_ESTOQUE[VLR_ESTOQUE_BRUTO])
```

### Medidas Móveis (8)

**CMV Móvel** · formato: `#,0`
```dax
CMV Móvel =
VAR DataContexto = MAX(F_CMV[DTFATUR])
VAR CMV =
    IF([Vlr CMV] > 0,
        CALCULATE(
            [Vlr CMV],
            DATESBETWEEN(
                D_CALENDARIO[Data],
                DataContexto - [Valor Periodo] + 1,
                DataContexto
            )
        )
    )
RETURN
CMV
```

**CMV Móvel Dias Úteis**
```dax
CMV Móvel Dias Úteis =
VAR DataEixo = MAX ( F_CMV[DTFATUR] )

VAR DatasValidas =
    TOPN (
        31,
        FILTER (
            ALL ( F_CMV[DTFATUR] ),
            F_CMV[DTFATUR] <= DataEixo
        ),
        F_CMV[DTFATUR], DESC
    )

RETURN
IF([Vlr CMV] > 0,
    CALCULATE (
        [Vlr CMV],
        REMOVEFILTERS ( D_CALENDARIO ),   -- quebra o eixo
        TREATAS ( DatasValidas, F_CMV[DTFATUR] )
    )
)
```

**CMV Móvel LM**
```dax
CMV Móvel LM =
CALCULATE(
        [CMV Móvel],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
```

**Entradas do dia**
```dax
Entradas do dia =
/*VAR AnoMaximo = YEAR(MAX(FENTRADAS_TROCA_AUDITORIA[DTNEG]))
VAR MesMaximo = MONTH(MAX(FENTRADAS_TROCA_AUDITORIA[DTNEG]))
VAR Entradas =
    CALCULATE(
        SUM(FENTRADAS_TROCA_AUDITORIA[VLR_COM_ICMS]),
        FILTER(
            D_CALENDARIO,
            YEAR(D_CALENDARIO[Data] = AnoMaximo) &&
            MONTH(D_CALENDARIO[Data] = MesMaximo)
        )
    )
RETURN
Entradas*/
```

**Est. Médio Dia Móvel** · formato: `#,0`
```dax
Est. Médio Dia Móvel =
VAR DataContexto = MAX(F_ESTOQUE[DTCONTAGEM])
VAR EstoqueMedio =
    IF([Estoque Médio Diário] > 0,
        CALCULATE(
            [Estoque Médio Diário],
            DATESBETWEEN(
                D_CALENDARIO[Data],
                DataContexto - [Valor Periodo] + 1,
                DataContexto
            )
        )
    )
RETURN
EstoqueMedio
```

**Est. Médio Dia Móvel LM**
```dax
Est. Médio Dia Móvel LM =
CALCULATE(
        [Est. Médio Dia Móvel],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
```

**Estoque Do dia Anterior**
```dax
Estoque Do dia Anterior =
VAR DataDiaAnt = MAX(F_ESTOQUE[DTCONTAGEM]) -1
VAR EstoqueDoDia =
    CALCULATE(
        [Vlr Estoque Bruto],
        F_ESTOQUE[DTCONTAGEM] = DataDiaAnt
    )
RETURN
EstoqueDoDia
```

**Estoque Do Ultimo Dia** · formato: `#,0`
```dax
Estoque Do Ultimo Dia =
VAR DataMax = MAX(F_ESTOQUE[DTCONTAGEM])
VAR EstoqueDoDia =
    CALCULATE(
        [Vlr Estoque Bruto],
        D_CALENDARIO[Data] = DataMax
    )
RETURN
EstoqueDoDia
```

### Medidas Giro Estoque (17)

**% acima de 100** · formato: `0.00%;-0.00%;0.00%`
```dax
% acima de 100 =
DIVIDE([Qtd Acima de 100], [Qtd. itens sem giro com estoque])
```

**% entre 60 a 80** · formato: `0.00%;-0.00%;0.00%`
```dax
% entre 60 a 80 =
DIVIDE([Qtd 60 a 80], [Qtd. itens sem giro com estoque])
```

**% entre 81 a 100** · formato: `0.00%;-0.00%;0.00%`
```dax
% entre 81 a 100 =
DIVIDE([Qtd 81 a 100], [Qtd. itens sem giro com estoque])
```

**% Qtd Itens Sem Giro** · formato: `0%;-0%;0%`
```dax
% Qtd Itens Sem Giro =
VAR vQtdTotal = 
CALCULATE(
    [Qtd. itens sem giro com estoque],
    ALL(D_COMPRADOR[NOME_COMPRADOR])
)

VAR vQtdEstoque = [Qtd. itens sem giro com estoque]
VAR vPerc = DIVIDE(vQtdEstoque, vQtdTotal)
RETURN
vPerc
```

**% Vlr estoque** · formato: `0%;-0%;0%`
```dax
% Vlr estoque =
VAR vValorTotal = 
CALCULATE(
    [Vlr Estoque Total],
    ALL(D_COMPRADOR[NOME_COMPRADOR])
)

VAR vValorEstoque = [Vlr Estoque Total]
VAR vPerc = DIVIDE(vValorEstoque, vValorTotal)
RETURN
vPerc
```

**Cor Selecionada Giro**
```dax
Cor Selecionada Giro =
VAR vSelecao = SELECTEDVALUE('_Giro Qtd. vs Valor'[_Giro Qtd. vs Valor Pedido])

RETURN
SWITCH(
    TRUE(),
    vSelecao = 0, "#2E7078",
    vSelecao = 1, "#00438A"
)
```

**Dias sem giro** · formato: `0`
```dax
Dias sem giro =
VAR vUltimadata = MAX(FGIRO[DT_ATUAL])
VAR vDiasSemGiro = 
 CALCULATE(
    SUM(FGIRO[DIAS_SEM_VENDA]),
    FGIRO[DT_ATUAL] = TODAY()-1
)
RETURN
vDiasSemGiro
```

**Dias Sem Giro Marca Ponderada**
```dax
Dias Sem Giro Marca Ponderada =
DIVIDE(
    SUMX(
        VALUES(D_PRODUTO[CODPROD]),
        [Dias sem giro] * [Vlr Estoque Total]
    ),
    SUMX(
        VALUES(D_PRODUTO[CODPROD]),
        [Vlr Estoque Total]
    )
)
```

**Estoque** · formato: `0.0`
```dax
Estoque =
VAR vUltimaData = MAX(FGIRO[DT_ATUAL])
VAR vEstoque = 
CALCULATE(
    SUM(FGIRO[ESTOQUE]),
    FGIRO[DT_ATUAL] = vUltimaData
)

RETURN
vEstoque
```

**Pareto Qtd. Itens Sem Giro** · formato: `0.0%;-0.0%;0.0%`
```dax
Pareto Qtd. Itens Sem Giro =
VAR vQtdAll = 
CALCULATE(
    [Qtd. itens sem giro com estoque],
    ALLSELECTED(D_PRODUTO[MARCA])
)
VAR vQtd = [Qtd. itens sem giro com estoque]
VAR vPareto = DIVIDE(vQtd, vQtdAll)

RETURN
vPareto
```

**Qtd 60 a 80** · formato: `0`
```dax
Qtd 60 a 80 =
CALCULATE(
    [Qtd. itens sem giro com estoque],
    FGIRO[Faixa] = "60 - 80 dias"
)
```

**Qtd 81 a 100** · formato: `0`
```dax
Qtd 81 a 100 =
CALCULATE(
    [Qtd. itens sem giro com estoque],
    FGIRO[Faixa] = "81 - 100 dias"
)
```

**Qtd Acima de 100** · formato: `0`
```dax
Qtd Acima de 100 =
CALCULATE(
    [Qtd. itens sem giro com estoque],
    FGIRO[Faixa] = "Acima de 100 dias"
)
```

**Qtd itens sem giro** · formato: `#,0`
```dax
Qtd itens sem giro =
VAR vUltimaData = MAX(FGIRO[DT_ATUAL])

RETURN
CALCULATE(
    COUNT(FGIRO[CODPROD]),
    FGIRO[DT_ATUAL] = vUltimaData
)
```

**Qtd. itens sem giro com estoque** · formato: `#,0`
```dax
Qtd. itens sem giro com estoque =
CALCULATE(
    [Qtd itens sem giro],
    FGIRO[ESTOQUE] > 0
)
```

**Titulo Local**
```dax
Titulo Local =
"Itens Sem Giro: Local " & SELECTEDVALUE(D_LOCAL[CODLOCAL])
```

**Vlr Estoque Total** · formato: `"R$"\ #,0;-"R$"\ #,0;"R$"\ #,0`
```dax
Vlr Estoque Total =
VAR UltimaData =
    MAX(FGIRO[DT_ATUAL])
RETURN
CALCULATE(
    SUM(FGIRO[Vlr. Estoque]),
    FGIRO[DT_ATUAL] = UltimaData
)
```

### Metas (10)

**% Reducao Necessaria** · formato: `0%;-0%;0%`
```dax
% Reducao Necessaria =
VAR ReducaoContexto = [Redução Necessária]
VAR ReducaoAll =
    CALCULATE(
        [Redução Necessária],
        ALLSELECTED(D_PRODUTO)
    )
VAR ReducaoPercent = DIVIDE(ReducaoContexto, ReducaoAll)
RETURN
ReducaoPercent
```

**Calculo Meta** · formato: `0.0`
```dax
Calculo Meta =
VAR Periodo = [Valor Periodo]
VAR CMVContexto = [CMV Móvel]
VAR EstoqueContexto = [Est. Médio Dia Móvel]
VAR EstoqueFinalIdeal =
        SUMX(
            VALUES(D_GRUPO[CODGRUPOPROD]),
            VAR CMV_Grupo =
                CALCULATE([CMV Móvel])
            VAR MetaGrupo =
                CALCULATE(SUM(FGRUPOS_META[META]))
            RETURN
                DIVIDE(CMV_Grupo, Periodo) * MetaGrupo
        )
VAR EstoqueMedioNecessario = DIVIDE((EstoqueContexto + EstoqueFinalIdeal),2)
VAR MetaFinal = DIVIDE(EstoqueMedioNecessario, CMVContexto) * Periodo
RETURN
MetaFinal
```

**Meta Corp**
```dax
Meta Corp =
CALCULATE(
        [Calculo Meta],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
```

**Meta Dinâmica**
```dax
Meta Dinâmica =
VAR MetaDoMes = [Meta do Mês] 
VAR MetaGrupos = [Meta Grupos] 
VAR FiltroVisualProduto =
    ISINSCOPE(D_PRODUTO[CODGRUPOPROD])
RETURN 
SWITCH( 
    TRUE(), 
    FiltroVisualProduto, MetaGrupos, MetaDoMes
)
```

**Meta do Mês**
```dax
Meta do Mês =
VAR Periodo = [Valor Periodo]
VAR CMVContexto = 
    CALCULATE(
        [CMV Móvel],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR EstoqueContexto = 
    CALCULATE(
        [Est. Médio Dia Móvel],
        PREVIOUSMONTH(D_CALENDARIO[Data])
        )
VAR EstoqueFinalIdeal =
        SUMX(
            VALUES(D_GRUPO[CODGRUPOPROD]),
            VAR CMV_Grupo =
                CALCULATE(
                    [CMV Móvel],
                    PREVIOUSMONTH(D_CALENDARIO[Data])
                )
            VAR MetaGrupo =
                CALCULATE(SUM(FGRUPOS_META[META]))
            RETURN
                DIVIDE(CMV_Grupo, Periodo) * MetaGrupo
        )
VAR EstoqueMedioNecessario = DIVIDE((EstoqueContexto + EstoqueFinalIdeal),2)
VAR MetaFinal = DIVIDE(EstoqueMedioNecessario, CMVContexto) * Periodo
RETURN
MetaFinal
```

**Meta Grupos** · formato: `0`
```dax
Meta Grupos =
SUM(FGRUPOS_META[META])
```

**Meta Grupos p/ Matriz** · formato: `0`
```dax
Meta Grupos p/ Matriz =
IF(ISINSCOPE(D_PRODUTO[NOME_GRUPO]), SUM(FGRUPOS_META[META]))
```

**Meta Referencia Est. Final** · formato: `#,0`
```dax
Meta Referencia Est. Final =
VAR Periodo = [Valor Periodo]
VAR CMVContexto = [CMV Móvel LM]
VAR EstoqueContexto = [Est. Médio Dia Móvel LM]
VAR EstoqueFinalIdeal =
        SUMX(
            VALUES(D_PRODUTO[CODGRUPOPROD]),
            VAR CMV_Grupo =
                CALCULATE([CMV Móvel LM])
            VAR MetaGrupo =
                CALCULATE(SUM(FGRUPOS_META[META]))
            RETURN
                DIVIDE(CMV_Grupo, Periodo) * MetaGrupo
        )
VAR EstoqueMedioNecessario = DIVIDE((EstoqueContexto + EstoqueFinalIdeal),2)
VAR MetaFinal = DIVIDE(EstoqueMedioNecessario, CMVContexto) * Periodo
RETURN
EstoqueFinalIdeal
```

**Meta Troca**
```dax
Meta Troca =
SUM(F_META_TROCA[Meta de Troca (R$)])
```

**Redução Necessária**
```dax
Redução Necessária =
VAR ReducaoLinha =
    [Est. Médio Dia Móvel LM] - [Meta Referencia Est. Final]
RETURN
IF(
    ISINSCOPE(D_PRODUTO[NOME_GRUPO]), -- ajuste para a coluna que define a linha
    -- CONTEXTO DE LINHA
    IF(ReducaoLinha < 0, 0, ReducaoLinha),

    -- CONTEXTO DE TOTAL
    SUMX(
        VALUES(D_PRODUTO[NOME_GRUPO]),
        VAR ReducaoCalc =
            [Est. Médio Dia Móvel LM] - [Meta Referencia Est. Final]
        RETURN
            IF(ReducaoCalc > 0, ReducaoCalc, 0)
    )
)
```

### MoM (24)

**% CMV MoM** · formato: `0%;-0%;0%`
```dax
% CMV MoM =
VAR MesAtual = [CMV Móvel]
VAR MesAnt =
    CALCULATE(
        [CMV Móvel],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR Variacao = MesAtual - MesAnt
VAR MoM = DIVIDE(Variacao, MesAnt)
RETURN
MoM
```

**MoM Entradas Qtd**
```dax
MoM Entradas Qtd =
VAR Entradas = [Quantidade Entradas]
VAR LM = 
    CALCULATE(
        [Quantidade Entradas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Entradas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
MoM
```

**MoM Entradas Vlr** · formato: `0%;-0%;0%`
```dax
MoM Entradas Vlr =
VAR Entradas = [Entradas]
VAR LM = 
    CALCULATE(
        [Entradas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Entradas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
MoM
```

**MoM Saídas Qtd**
```dax
MoM Saídas Qtd =
VAR Saidas = [Quantidade Saídas]
VAR LM = 
    CALCULATE(
        [Quantidade Saídas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saidas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
MoM
```

**MoM Saídas Vlr**
```dax
MoM Saídas Vlr =
VAR Saidas = [Saídas]
VAR LM = 
    CALCULATE(
        [Saídas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saidas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
MoM
```

**MoM Saldo Qtd**
```dax
MoM Saldo Qtd =
VAR Saldo = [Quantidade Saldo]
VAR LM = 
    CALCULATE(
        [Quantidade Saldo],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saldo - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
MoM
```

**MoM Saldo Vlr**
```dax
MoM Saldo Vlr =
VAR Saldo = [Estoque Do Ultimo Dia]
VAR LM = 
    CALCULATE(
        [Estoque Do Ultimo Dia],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saldo - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
MoM
```

**MoM Switch Entradas**
```dax
MoM Switch Entradas =
SWITCH( 
    SELECTEDVALUE(_Entradas[_Entradas Pedido]),
    0,[V | Var MoM Entradas Vlr], 
    1,[V | Var MoM Entradas Qtd] 
)
```

**MoM Switch Saídas**
```dax
MoM Switch Saídas =
SWITCH( 
    SELECTEDVALUE('_Saídas'[_Saídas Pedido]),
    0,[V | Var MoM Saídas Vlr], 
    1,[V | Var MoM Saídas Qtd] 
)
```

**MoM Switch Saldo**
```dax
MoM Switch Saldo =
SWITCH( 
    SELECTEDVALUE(_Saldo[_Saldo Pedido]),
    0,[V | Var MoM Saldo Vlr], 
    1,[V | Var MoM Saldo Qtd] 
)
```

**V | Var MoM CMV Total**
```dax
V | Var MoM CMV Total =
var vNum = FORMAT([Var CMV MoM],"+0,0;-0,0;0")
var vPerc = FORMAT([% CMV MoM],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Entradas Qtd**
```dax
V | Var MoM Entradas Qtd =
var vNum = FORMAT([Var Entradas Qtd],"+0,0;-0,0;0")
var vPerc = FORMAT([MoM Entradas Qtd],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Entradas Vlr**
```dax
V | Var MoM Entradas Vlr =
var vNum = FORMAT([Var Entradas Vlr],"+0,0;-0,0;0")
var vPerc = FORMAT([MoM Entradas Vlr],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Saídas Qtd**
```dax
V | Var MoM Saídas Qtd =
var vNum = FORMAT([Var Saídas Qtd],"+0,0;-0,0;0")
var vPerc = FORMAT([MoM Saídas Qtd],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Saídas Vlr**
```dax
V | Var MoM Saídas Vlr =
var vNum = FORMAT([Var Saídas Vlr],"+0,0;-0,0;0")
var vPerc = FORMAT([MoM Saídas Vlr],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Saldo Qtd**
```dax
V | Var MoM Saldo Qtd =
var vNum = FORMAT([Var Saldo Qtd],"+0,0;-0,0;0")
var vPerc = FORMAT([MoM Saldo Qtd],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**V | Var MoM Saldo Vlr**
```dax
V | Var MoM Saldo Vlr =
var vNum = FORMAT([Var Saldo Vlr],"+0,0;-0,0;0")
var vPerc = FORMAT([MoM Saldo Vlr],"▲ 0.0%;▼ 0.0%;0%")

return
vPerc&" | "&vNum
```

**Var CMV MoM** · formato: `#,0`
```dax
Var CMV MoM =
VAR MesAtual = [CMV Móvel]
VAR MesAnt =
    CALCULATE(
        [CMV Móvel],
        PREVIOUSMONTH(
            D_CALENDARIO[Data]
        )
    )
VAR Variacao = MesAtual - MesAnt
RETURN
Variacao
```

**Var Entradas Qtd**
```dax
Var Entradas Qtd =
VAR Entradas = [Quantidade Entradas]
VAR LM = 
    CALCULATE(
        [Quantidade Entradas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Entradas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
Variacao
```

**Var Entradas Vlr**
```dax
Var Entradas Vlr =
VAR Entradas = [Entradas]
VAR LM = 
    CALCULATE(
        [Entradas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Entradas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
Variacao
```

**Var Saídas Qtd**
```dax
Var Saídas Qtd =
VAR Saidas = [Quantidade Saídas]
VAR LM = 
    CALCULATE(
        [Quantidade Saídas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saidas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
Variacao
```

**Var Saídas Vlr**
```dax
Var Saídas Vlr =
VAR Saidas = [Saídas]
VAR LM = 
    CALCULATE(
        [Saídas],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saidas - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
Variacao
```

**Var Saldo Qtd**
```dax
Var Saldo Qtd =
VAR Saldo = [Quantidade Saldo]
VAR LM = 
    CALCULATE(
        [Quantidade Saldo],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saldo - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
Variacao
```

**Var Saldo Vlr**
```dax
Var Saldo Vlr =
VAR Saldo = [Estoque Do Ultimo Dia]
VAR LM = 
    CALCULATE(
        [Estoque Do Ultimo Dia],
        PREVIOUSMONTH(D_CALENDARIO[Data])
    )
VAR Variacao = Saldo - LM
VAR MoM = DIVIDE(Variacao, LM)
RETURN
Variacao
```

### Medidas Para Visuais (18)

**Condição Aviso**
```dax
Condição Aviso =
IF( 
    [Est. Médio Dia Móvel] > [Estoque Do Ultimo Dia],
     "Estoque atual abaixo da média, tendência de queda 👍",
     "Atenção!!! Estoque atual acima da média, tendência de alta 🚨" 
)
```

**Condição Cor do Eixo** · formato: `0`
```dax
Condição Cor do Eixo =
IF(
 [AUTONOMIA] >= [Meta Dinâmica], 1, 0
)
```

**Condição Cor do Eixo Grupos** · formato: `0`
```dax
Condição Cor do Eixo Grupos =
IF(
 [AUTONOMIA] >= [Meta Grupos], 1, 0
)
```

**Condição Farol**
```dax
Condição Farol =
IF(
 [AUTONOMIA] > [Meta Dinâmica], "🔴","🟢"
)
```

**Condição Farol Marcas**
```dax
Condição Farol Marcas =
IF(
 [AUTONOMIA] > [Meta Grupos], "🔴","🟢"
)
```

**Cor da Métrica**
```dax
Cor da Métrica =
SWITCH(
    SELECTEDVALUE('_Tipos_Análises'[_Medidas Campos]),
    NAMEOF('Medidas'[Est. Médio Dia Móvel]), "#9C9C9C",    
    NAMEOF('Medidas'[CMV Móvel]), "#447884",
    NAMEOF('Medidas'[Autonomia]), "#7CA293",
    NAMEOF('Medidas'[Estoque Do Ultimo Dia]), "#00438A",
    "#000000"
)
```

**Cor da Métrica Auditoria**
```dax
Cor da Métrica Auditoria =
SWITCH(
    SELECTEDVALUE('_Medidas_Audi_VLR'[_Medidas_Audi_VLR Campos]),
    NAMEOF('Medidas'[Estoque Do Ultimo Dia]), "#00438A",    
    NAMEOF('Medidas'[Entradas]), "#C4444E",
    NAMEOF('Medidas'[Saídas]), "#32A051",
    "#000000"
)
```

**Cor da Métrica Linha 1**
```dax
Cor da Métrica Linha 1 =
SWITCH(
    SELECTEDVALUE('_Linha_1'[_Linha_1 Campos]),
    NAMEOF('Medidas'[Est. Médio Dia Móvel]), "#9C9C9C",    
    NAMEOF('Medidas'[CMV Móvel]), "#447884",
    NAMEOF('Medidas'[Autonomia]), "#7CA293",
    NAMEOF('Medidas'[Estoque Do Ultimo Dia]), "#00438A",
    "#000000"
)
```

**Cor da Métrica Linha 2**
```dax
Cor da Métrica Linha 2 =
SWITCH(
    SELECTEDVALUE('_Linha_2'[_Linha_2 Campos]),
    NAMEOF('Medidas'[Est. Médio Dia Móvel]), "#9C9C9C",    
    NAMEOF('Medidas'[CMV Móvel]), "#447884",
    NAMEOF('Medidas'[Autonomia]), "#7CA293",
    NAMEOF('Medidas'[Estoque Do Ultimo Dia]), "#00438A",
    "#000000"
)
```

**Cor da Métrica Troca**
```dax
Cor da Métrica Troca =
SWITCH(
    SELECTEDVALUE('_Medidas_Troca_VLR'[_Medidas_Troca Campos]),
    NAMEOF('Medidas'[Estoque Do Ultimo Dia]), "#00438A",    
    NAMEOF('Medidas'[Entradas]), "#C4444E",
    NAMEOF('Medidas'[Saídas]), "#32A051",
    "#000000"
)
```

**Cor Variacao**
```dax
Cor Variacao =
VAR DiaAnterior = [Estoque Do dia Anterior]
VAR DiaAtual = [Estoque Do Ultimo Dia]
VAR Variacao = DiaAtual - DiaAnterior 

RETURN
IF(Variacao >= 0, "2", "1")
```

**Diferença Estoque**
```dax
Diferença Estoque =
[Estoque Do Ultimo Dia] - [Estoque Médio Diário]
```

**Farol**
```dax
Farol =
IF(
    [Estoque Do Ultimo Dia] > [Meta Troca], "🔴", "🟢"
)
```

**Legenda Histórico**
```dax
Legenda Histórico =
"⚫"
```

**MAX**
```dax
MAX =
[Meta Dinâmica] * 2
```

**MAX Meta Grupo**
```dax
MAX Meta Grupo =
[Meta Grupos] * 2
```

**Valor Cascata** · formato: `#,0.00`
```dax
Valor Cascata =
VAR EtapaSel = SELECTEDVALUE('Fluxo Estoque'[Etapas])

RETURN
SWITCH(
    EtapaSel,
    "Entradas",          [Entradas],
    "Saídas",          - [Saídas],
    "Saldo Anterior",    [Sobra do Saldo]
)
```

**Variação Est Dia Anterior**
```dax
Variação Est Dia Anterior =
VAR DiaAnterior = [Estoque Do dia Anterior]
VAR DiaAtual = [Estoque Do Ultimo Dia]
VAR Variacao = DiaAtual - DiaAnterior 

RETURN
IF(Variacao >= 0, UNICHAR(9650), UNICHAR(9660))
```

### Medidas Tooltip Compradores (4)

**Estoque Necessário**
```dax
Estoque Necessário =
[Média CMV] * [Meta Dinâmica]
```

**Média CMV**
```dax
Média CMV =
DIVIDE([CMV Móvel], [Valor Periodo])
```

**Necessario Sobre Atual** · formato: `0.00%;-0.00%;0.00%`
```dax
Necessario Sobre Atual =
DIVIDE([Est. Médio Dia Móvel], [Estoque Necessário])
```

**Redução**
```dax
Redução =
[Estoque Necessário] - [Est. Médio Dia Móvel]
```
