# Q2 - Produção de vinho por categoria em 2001: França, Itália, Espanha, Portugal e restantes países
# Dados: Comissão Europeia, produção anual de vinho na UE (1997-2024), ficheiro wine_prod_EU.xlsx

library(readxl)
library(ggplot2)

df <- read_excel("wine_prod_EU.xlsx")   # ajustar o caminho para o ficheiro

# Remover observações sem categoria e o grupo "Non-Vinified"
df <- df[!is.na(df$Category), ]
df <- df[df$`Product Group` != "Non-Vinified", ]

# Ano de 2001 e agrupamento dos países
df_2001 <- df[df$Year == 2001, ]
focus_countries <- c("France", "Italy", "Spain", "Portugal")
df_2001$CountryGroup <- ifelse(df_2001$`Member State` %in% focus_countries,
                               df_2001$`Member State`, "Others")

df_agg <- aggregate(Production ~ CountryGroup + Category, data = df_2001, sum)

ggplot(df_agg, aes(x = CountryGroup, y = Production, fill = Category)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Wine Production by Category and Country Group in 2001",
       x = "Country",
       y = "Production (10^3 hL)",
       fill = "Category") +
  theme_minimal()
