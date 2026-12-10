# =====================================================================
# Configuração comum a todos os capítulos.
# Cada capítulo com código começa com:
#   source("R/_setup.R")
# =====================================================================

library(ggplot2)

# Vírgula decimal em tabelas e no texto (padrão brasileiro).
options(OutDec = ",")

# Números escritos no texto com `r objeto`:
#   inteiros  -> com separador de milhar: 2.500
#   decimais  -> duas casas: 3,93
# Anos não levam ponto: escreva `r as.character(ano)`.
# Para outro número de casas, use num(objeto, casas) no próprio texto.
knitr::knit_hooks$set(inline = function(x) {
  if (is.numeric(x) && length(x) == 1 && !is.na(x)) {
    if (x == round(x)) {
      x <- formatC(x, format = "d", big.mark = ".")
    } else {
      x <- formatC(x, format = "f", digits = 2, big.mark = ".", decimal.mark = ",")
    }
  }
  x
})

# Número com um número fixo de casas decimais: num(0.6511, 3) -> "0,651".
num <- function(x, casas = 2) {
  formatC(x, format = "f", digits = casas, big.mark = ".", decimal.mark = ",")
}

# Proporção como porcentagem: pct(0.6511) -> "65,1%".
pct <- function(x, casas = 1) paste0(num(100 * x, casas), "%")

# Aparência dos gráficos: fonte serifada, como o texto.
theme_set(theme_minimal(base_size = 10, base_family = "serif"))

# Quadro com bordas fechadas (NBR 14724:2024: quadros têm as laterais
# fechadas; tabelas, não). Recebe um data.frame e as larguras das colunas.
#   quadro(dados, larguras = c("4cm", "10cm"))
# Use dentro de um bloco ::: {#qdr-rotulo} ... :::.
quadro <- function(dados, larguras) {
  escapa <- function(x) gsub("([&%$#_{}])", "\\\\\\1", x)  # caracteres especiais do LaTeX
  colunas <- paste0("|", paste0(">{\\raggedright\\arraybackslash}p{", larguras, "}",
                                collapse = "|"), "|")
  linha <- function(v) paste0(paste(escapa(as.character(v)), collapse = " & "), " \\\\ \\hline")
  corpo <- vapply(seq_len(nrow(dados)), function(i) linha(unlist(dados[i, ])), character(1))
  knitr::asis_output(paste(c(
    paste0("\\begin{tabular}{", colunas, "}"), "\\hline",
    linha(names(dados)), corpo, "\\end{tabular}"), collapse = "\n"))
}

# Tabelas do modelsummary com números como texto simples (a vírgula
# decimal vem de num(), usada no argumento fmt).
options(modelsummary_format_numeric_latex = "plain")
