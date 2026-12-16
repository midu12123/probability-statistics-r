# Q7 - Estimação de máxima verosimilhança para uma distribuição gama
# O parâmetro de forma não tem solução explícita e é obtido numericamente com uniroot.
# Resultado: moda estimada = 4.05 cm

# Dados fornecidos
n <- 19
soma_x <- 78.58
soma_logx <- 26.77

# Valores intermediários
media <- soma_x / n
media_log <- soma_logx / n

# Função a resolver: log(a) - digamma(a) = log(media) - media_log
gama_eq <- function(alpha) {
  log(alpha) - digamma(alpha) - (log(media) - media_log)
}

# Resolver com uniroot no intervalo [43.2, 46.8]
alpha_hat <- uniroot(gama_eq, interval = c(43.2, 46.8))$root

# Estimativa de lambda
lambda_hat <- alpha_hat / media

# Estimativa do modo = (alpha - 1)/lambda
modo <- (alpha_hat - 1) / lambda_hat

# Resultado final arredondado
round(modo, 2)
