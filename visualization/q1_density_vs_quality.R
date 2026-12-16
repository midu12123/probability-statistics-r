# Q1 - Boxplots paralelos: raiz quadrada da densidade vs. qualidade do vinho
# Dados: vinho verde branco (Cortez et al., 2009), qualidade de 1 a 5

library(ggplot2)

dados <- read.csv("https://web.tecnico.ulisboa.pt/paulo.soares/pe/projeto/winequality-white-q5.csv")
print(head(dados))

# Raiz quadrada da densidade
dados$sqrt_density <- sqrt(dados$density)

grafico <- ggplot(dados, aes(x = factor(quality), y = sqrt_density)) +
  geom_boxplot(outlier.shape = NA) +                       # boxplots sem os outliers por omissão
  geom_jitter(aes(color = factor(quality)),                # pontos dispersos para evitar sobreposição
              width = 0.2, size = 1.5, alpha = 0.6) +
  labs(
    title = "Relationship between Square Root of Density and Wine Quality",
    x = "Wine Quality",
    y = "Square Root of Density"
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(grafico)
