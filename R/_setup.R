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
#   decimais pequenos (abaixo de 0,01) -> dois algarismos significativos:
#                0,00031, para que um valor-p pequeno não vire "0,00";
#                abaixo de 0,0001 -> "< 0,0001"
#   vetores   -> números separados por ponto e vírgula: 1,50; 2
#   datas     -> dia/mês/ano: 10/12/2026
# Anos não levam ponto: escreva `r as.character(ano)`.
# Para outro número de casas, use num(objeto, casas) no próprio texto.
knitr::knit_hooks$set(inline = function(x) {
  if (inherits(x, "Date")) {
    x <- format(x, "%d/%m/%Y")
  } else if (is.numeric(x)) {
    x <- vapply(as.numeric(x), formata_numero, character(1))
  } else {
    x <- as.character(x)   # texto, fatores, valores lógicos
  }
  paste(x, collapse = "; ")  # vários valores: separados por ponto e vírgula
})

# Um número no padrão brasileiro. O formato "f" aceita números de
# qualquer tamanho (o "d" falha acima de 2,1 bilhões).
formata_numero <- function(x) {
  if (is.na(x)) return("NA")
  if (is.infinite(x)) return(if (x > 0) "∞" else "−∞")
  if (x == round(x)) return(num(x, 0))
  if (abs(x) < 0.0001) return(if (x > 0) "< 0,0001" else "> -0,0001")
  if (abs(x) < 0.01) {
    casas <- 1 - floor(log10(abs(x)))             # dois algarismos significativos
    return(sub("(,[0-9]*?[1-9])0+$", "\\1", num(signif(x, 2), casas)))
  }
  num(x, 2)
}

# Número com um número fixo de casas decimais: num(0.6511, 3) -> "0,651".
num <- function(x, casas = 2) {
  x <- as.numeric(x)
  x <- round(x, casas) + 0   # o "+ 0" evita "-0,00" para negativos muito pequenos
  out <- formatC(x, format = "f", digits = casas, big.mark = ".", decimal.mark = ",")
  out <- sub("^-(0(,0+)?)$", "\\1", out)
  out[is.na(x)] <- "NA"
  out
}

# Proporção como porcentagem: pct(0.6511) -> "65,1%".
pct <- function(x, casas = 1) {
  out <- paste0(num(100 * x, casas), "%")
  out[is.na(x)] <- "NA"
  out
}

# Aparência dos gráficos: fonte serifada, como o texto.
theme_set(theme_minimal(base_size = 10, base_family = "serif"))

# Quadro com bordas fechadas (NBR 14724:2024: quadros têm as laterais
# fechadas; tabelas, não). Recebe um data.frame e as larguras das colunas.
#   quadro(dados, larguras = c("4cm", "10cm"))
# Use dentro de um bloco ::: {#qdr-rotulo} ... :::. Células com NA ficam vazias.
quadro <- function(dados, larguras) {
  # Caracteres especiais do LaTeX. A barra invertida é marcada antes e
  # trocada no fim, para não ser confundida com as barras inseridas aqui.
  escapa <- function(x) {
    x <- gsub("\\", "\001", x, fixed = TRUE)
    x <- gsub("([&%$#_{}])", "\\\\\\1", x)
    x <- gsub("~", "\\textasciitilde{}", x, fixed = TRUE)
    x <- gsub("^", "\\textasciicircum{}", x, fixed = TRUE)
    gsub("\001", "\\textbackslash{}", x, fixed = TRUE)
  }
  dados <- as.data.frame(dados, check.names = FALSE)        # aceita matriz e tibble
  if (length(larguras) != ncol(dados)) {
    stop("quadro(): ", ncol(dados), " colunas, mas ", length(larguras),
         " larguras. Informe uma largura para cada coluna.")
  }
  dados[] <- lapply(dados, function(v) {                       # fatores viram texto
    v <- as.character(v); v[is.na(v)] <- ""; v                 # e NA vira célula vazia
  })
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
