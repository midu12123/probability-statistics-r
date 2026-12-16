# Probabilidade e Estatística em R

Projeto da unidade curricular **Probabilidade e Estatística** da Licenciatura em Engenharia Eletrónica (LEE) do Instituto Superior Técnico. Divide-se em duas partes: visualização de dados com **ggplot2** e simulação e inferência estatística.

## Visualização de dados (ggplot2)

### Densidade vs. qualidade do vinho
Boxplots paralelos da raiz quadrada da densidade para cada nível de qualidade, num conjunto de cerca de 4900 vinhos verdes brancos. Os pontos estão dispersos (*jitter*) para reduzir a sobreposição.
[`q1_densidade_vs_qualidade.R`](visualizacao/q1_densidade_vs_qualidade.R)

<img src="imagens/q1-densidade-qualidade.png" width="560" alt="Boxplots da densidade por qualidade">

### Produção de vinho na UE em 2001
Produção por categoria de vinho em França, Itália, Espanha, Portugal e nos restantes países, com dados da Comissão Europeia. Inclui limpeza e agregação dos dados.
[`q2_producao_vinho_ue_2001.R`](visualizacao/q2_producao_vinho_ue_2001.R)

<img src="imagens/q2-producao-vinho-ue.png" width="560" alt="Produção de vinho por país e categoria">

### Temperatura horária em junho de 2012
Série temporal da temperatura hora a hora, com a mediana diária sobreposta.
[`q3_temperatura_junho_2012.R`](visualizacao/q3_temperatura_junho_2012.R)

<img src="imagens/q3-temperatura-junho-2012.png" width="560" alt="Temperatura horária em junho de 2012">

## Simulação e inferência

| Script | Tema |
|---|---|
| [`q4_weibull_monte_carlo.R`](simulacao-inferencia/q4_weibull_monte_carlo.R) | Valor esperado de uma distribuição de Weibull (tempo de vida de uma componente aeronáutica) calculado de duas formas: com a função gama e por integração de Monte Carlo |
| [`q5_dados_grao_duque.R`](simulacao-inferencia/q5_dados_grao_duque.R) | O problema do Grão-Duque da Toscana: porque é que a soma 10 com três dados sai mais vezes do que a soma 9, verificado por simulação |
| [`q7_maxima_verosimilhanca_gama.R`](simulacao-inferencia/q7_maxima_verosimilhanca_gama.R) | Estimação de máxima verosimilhança dos parâmetros de uma distribuição gama, com resolução numérica (`uniroot` e função digama) |

## Como correr

Os scripts precisam do R com os pacotes `ggplot2` e `readxl`. Os scripts Q1 e Q3 descarregam os dados diretamente da internet. O Q2 precisa do ficheiro `wine_prod_EU.xlsx` na mesma pasta.
