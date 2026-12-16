# Q3 - Variação horária da temperatura em junho de 2012, com a mediana diária
# Dados: condições climáticas horárias de 2010 a 2014 (fonte: Kaggle)

library(ggplot2)

url <- "https://web.tecnico.ulisboa.pt/paulo.soares/pe/projeto/clima.csv"
clima <- read.csv(url, stringsAsFactors = FALSE)
clima$Data <- as.POSIXct(clima$Data, format = "%Y-%m-%d %H:%M:%S")

# Selecionar junho de 2012
junho2012 <- clima[format(clima$Data, "%Y-%m") == "2012-06", ]
junho2012$dia <- as.Date(junho2012$Data)

# Mediana diária da temperatura
mediana_diaria <- aggregate(Temperatura ~ dia, data = junho2012, FUN = median)
mediana_diaria$dia <- as.POSIXct(mediana_diaria$dia)

junho2012 <- junho2012[!is.na(junho2012$Data) & !is.na(junho2012$Temperatura), ]
mediana_diaria <- mediana_diaria[!is.na(mediana_diaria$dia) &
                                 !is.na(mediana_diaria$Temperatura), ]

grafico <- ggplot() +
  geom_line(data = junho2012, aes(x = Data, y = Temperatura),
            color = "blue", alpha = 0.4) +
  geom_line(data = mediana_diaria, aes(x = dia, y = Temperatura),
            color = "red", linewidth = 1) +
  labs(
    title = "Variação horária da Temperatura em junho de 2012",
    x = "Data e hora",
    y = "Temperatura (°C)",
    caption = "Fonte: Dados climáticos"
  ) +
  scale_x_datetime(date_labels = "%d/%m", date_breaks = "5 days") +
  theme_minimal() +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    axis.text.x = element_text(angle = 45, hjust = 1)
  )

print(grafico)
