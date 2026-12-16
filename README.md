# Probability and Statistics in R

Project for the **Probability and Statistics** course of the BSc in Electronics Engineering at Instituto Superior Técnico (IST). It has two parts: data visualisation with **ggplot2**, and simulation and statistical inference.

## Data visualisation (ggplot2)

### Density vs. wine quality
Parallel box plots of the square root of density for each quality level, in a dataset of about 4,900 white Vinho Verde wines. Points are jittered to reduce overlap.
[`q1_densidade_vs_qualidade.R`](visualizacao/q1_densidade_vs_qualidade.R)

<img src="imagens/q1-densidade-qualidade.png" width="560" alt="Box plots of density by quality">

### Wine production in the EU in 2001
Production by wine category in France, Italy, Spain, Portugal and the remaining countries, using European Commission data. Includes data cleaning and aggregation.
[`q2_producao_vinho_ue_2001.R`](visualizacao/q2_producao_vinho_ue_2001.R)

<img src="imagens/q2-producao-vinho-ue.png" width="560" alt="Wine production by country and category">

### Hourly temperature in June 2012
Time series of the hourly temperature, with the daily median overlaid.
[`q3_temperatura_junho_2012.R`](visualizacao/q3_temperatura_junho_2012.R)

<img src="imagens/q3-temperatura-junho-2012.png" width="560" alt="Hourly temperature in June 2012">

## Simulation and inference

| Script | Topic |
|---|---|
| [`q4_weibull_monte_carlo.R`](simulacao-inferencia/q4_weibull_monte_carlo.R) | Expected value of a Weibull distribution (lifetime of an aircraft component) computed in two ways: with the gamma function and by Monte Carlo integration |
| [`q5_dados_grao_duque.R`](simulacao-inferencia/q5_dados_grao_duque.R) | The Grand Duke of Tuscany's problem: why a sum of 10 with three dice comes up more often than a sum of 9, checked by simulation |
| [`q7_maxima_verosimilhanca_gama.R`](simulacao-inferencia/q7_maxima_verosimilhanca_gama.R) | Maximum likelihood estimation of the parameters of a gamma distribution, solved numerically (`uniroot` and the digamma function) |

## How to run

The scripts need R with the `ggplot2` and `readxl` packages. Q1 and Q3 download their data directly from the internet. Q2 needs the file `wine_prod_EU.xlsx` in the same folder.
