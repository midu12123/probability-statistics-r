# Q5 - Problema do Grão-Duque da Toscana: soma 9 vs. soma 10 em três dados
# Simula as jogadas e compara as frequências relativas das duas somas

set.seed(1478)  # fixa a semente

n <- 38000  # número de jogadas

# Simula 3 lançamentos de dados por jogada (valores de 1 a 6)
lancamentos <- matrix(sample(1:6, 3 * n, replace = TRUE), ncol = 3)

# Soma dos 3 dados em cada jogada
somas <- rowSums(lancamentos)

# Frequências relativas
freq_9 <- sum(somas == 9) / n
freq_10 <- sum(somas == 10) / n

# Diferença absoluta entre as frequências
diferenca <- abs(freq_10 - freq_9)
round(diferenca, 4)
