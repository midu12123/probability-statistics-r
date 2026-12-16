# Q4 - Valor esperado de uma Weibull: fórmula exata (função gama) vs. integração de Monte Carlo
# Resultado: diferença absoluta = 0.019

# 1. Calcular valor esperado teórico usando a função gamma
lambda <- 13
k <- 9
valor_esperado_teorico <- lambda * gamma(1 + 1/k)
cat("Valor esperado teórico:", round(valor_esperado_teorico, 4), "\n")

# 2. Gerar amostra usando Monte Carlo
set.seed(2273)
amostra <- rweibull(7000, shape = k, scale = lambda)
valor_esperado_aproximado <- mean(amostra)
cat("Valor esperado via Monte Carlo:", round(valor_esperado_aproximado, 4), "\n")

# 3. Diferença absoluta
diferenca <- abs(valor_esperado_teorico - valor_esperado_aproximado)
cat("Diferença absoluta:", round(diferenca, 4), "\n")
