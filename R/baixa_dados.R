# =====================================================================
# Baixa os dados usados no Capítulo 5 e os salva em dados/.
# Rode uma vez (botão "Source"), e de novo só quando quiser atualizar.
# O PDF lê o arquivo salvo e não depende da internet para ser gerado.
# =====================================================================

# Se aparecer "could not be downloaded", espere alguns minutos e rode de
# novo: em geral é uma falha passageira do servidor do Banco Mundial.

# Crescimento real do PIB do Brasil (% ao ano), Banco Mundial (WDI)
pib <- WDI::WDI(country = "BR", indicator = "NY.GDP.MKTP.KD.ZG",
                start = 1961, end = 2023)

# Guarda também a data do acesso, que vai na referência da base
attr(pib, "data_acesso") <- Sys.Date()

saveRDS(pib, "dados/pib_brasil_wdi.rds")

# IMPORTANTE: atualize também a data de acesso da referência da base
# (campo urldate da chave worldbankwdi no referencias.bib, ou "Acessado"
# no Zotero). O texto usa a data acima; a lista de referências usa a do .bib.
message("Dados salvos. Data de acesso: ", format(Sys.Date(), "%d/%m/%Y"),
        ". Atualize o urldate de worldbankwdi no referencias.bib.")
