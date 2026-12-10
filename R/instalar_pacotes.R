# =====================================================================
# Instala tudo o que o modelo precisa dentro do R.
# Rode uma única vez: abra este arquivo no RStudio e clique em "Source"
# (ou, no Console, digite source("R/instalar_pacotes.R") e tecle Enter).
# =====================================================================

# 1. Pacotes do R usados pelo modelo
pacotes <- c("rmarkdown", "knitr", "ggplot2", "kableExtra", "scales", "tinytex",
             "modelsummary", "WDI", "renv")
faltando <- setdiff(pacotes, rownames(installed.packages()))
if (length(faltando) > 0) install.packages(faltando)

# 2. LaTeX (TinyTeX), necessário para gerar o PDF
if (!tinytex::is_tinytex()) tinytex::install_tinytex()

# 3. Pacotes LaTeX usados pelo formato (os demais são instalados
#    automaticamente na primeira renderização)
tinytex::tlmgr_install(c("tex-gyre", "memoir", "icomma", "pdfpages", "caption", "fontspec"))

message("Instalação concluída. Feche e abra o RStudio de novo antes de renderizar.")
