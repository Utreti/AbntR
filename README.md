# AbntR: trabalhos acadêmicos reprodutíveis com Quarto, R e ABNT

Modelo e guia para escrever TCCs, dissertações e teses segundo as normas
da ABNT, com Quarto e R. O objetivo é ajudar estudantes a produzir
pesquisa reprodutível: os números, as tabelas, os gráficos e as equações
do trabalho são gerados a partir dos dados no momento em que o documento
é renderizado, e nenhum resultado é copiado à mão.

O PDF gerado por este projeto é, ele próprio, o guia: explica cada norma
e mostra o que escrever no arquivo `.qmd` e o resultado no documento.

## O que o guia cobre

- Instalação passo a passo no **Windows** e no **Linux** (R, RStudio,
  Quarto, TinyTeX, pacotes do R e do LaTeX), para quem nunca usou essas
  ferramentas.
- Como gerar o PDF (botão *Render Book* no RStudio ou `quarto render`).
- Citações conforme a NBR 10520:2023: indireta, direta curta, direta
  longa, supressões, acréscimos, destaques, tradução e citação de citação
  (*apud*), com notas de rodapé.
- Seções, alíneas, destaques, siglas, equações, ilustrações, tabelas,
  apêndices e anexos (NBR 14724:2024, NBR 6024:2012).
- Análise reprodutível com o conjunto de dados `cars`: números no texto
  com `` `r objeto` ``, tabela, gráfico, equação preenchida com os
  coeficientes estimados e frases que mudam com o resultado.
- Tabela de regressão com vários modelos lado a lado (`modelsummary`) e
  dados oficiais baixados pelo próprio código (Banco Mundial, pacote
  `WDI`), com a data de acesso registrada.
- Quadros com lista própria, fontes e notas de ilustrações e tabelas,
  normas do IBGE para tabelas, tipos de referência no Zotero,
  elementos pré-textuais (errata, epígrafe, siglas, símbolos),
  glossário, apêndices e índice remissivo (NBR 6034:2004).


## Normas e versões

Normas seguidas (edições vigentes em dezembro de 2026; confira se há
edição mais recente antes de usar):

| Norma               | Assunto                                          |
|---------------------|--------------------------------------------------|
| ABNT NBR 14724:2024 | Trabalhos acadêmicos: apresentação               |
| ABNT NBR 10520:2023 | Citações em documentos: apresentação             |
| ABNT NBR 6023:2025  | Referências: elaboração                          |
| ABNT NBR 6024:2012  | Numeração progressiva das seções de um documento |
| ABNT NBR 6027:2012  | Sumário: apresentação                            |
| ABNT NBR 6028:2021  | Resumo, resenha e recensão: apresentação         |
| ABNT NBR 6034:2004  | Índice: apresentação                             |
| IBGE (1993)         | Normas de apresentação tabular, 3. ed.           |

Versões com que o modelo foi escrito e testado (dezembro de 2026, Linux):

- **R** 4.6.2, com os pacotes `knitr`, `rmarkdown`, `ggplot2`, `scales`,
  `kableExtra`, `modelsummary`, `WDI`, `renv` e `tinytex`;
- **Quarto** 1.8.27 (mínimo: 1.5);
- **LaTeX**: TinyTeX (TeX Live 2026), motor **LuaLaTeX**, classe `memoir`,
  fonte TeX Gyre Termes (`tex-gyre`), pacotes `etoolbox`, `indentfirst`,
  `graphicx`, `array`, `pdfpages`, `caption`, `icomma`, além
  dos carregados pelo próprio Quarto (`babel`, `geometry`, `hyperref`,
  `booktabs`, `longtable` etc.), e o programa `makeindex` para o índice.

O Apêndice A do PDF registra as versões usadas em cada renderização.

## Começo rápido

1. Instale R, RStudio e Quarto (detalhes no Capítulo 2 do PDF).
2. Abra `AbntR.Rproj` no RStudio.
3. Rode `R/instalar_pacotes.R` (botão *Source*) uma única vez.
4. No painel *Build*, clique em *Render Book*. O PDF sai em `_output/`.

## Onde editar

| O que                                        | Onde                          |
|----------------------------------------------|-------------------------------|
| Título, autor, ordem dos capítulos           | `_quarto.yml`                 |
| Instituição (padrão: PPGE/FCE/UFRGS)         | `instituicoes/*.yml`          |
| Banca, resumos, palavras-chave, siglas       | `_pretextual.yml`             |
| Texto                                        | `index.qmd`, `capitulos/*.qmd`|
| Referências                                  | `referencias.bib` (Zotero)    |
| Configuração comum do R                      | `R/_setup.R`                  |
| Aparência ABNT                               | `_extensions/abntr/`          |

## Outra instituição

Copie `instituicoes/modelo.yml`, preencha os dados e troque o arquivo em
`metadata-files` no `_quarto.yml`. Nada mais precisa mudar.

## Pdf gerado pelo modelo para referência

https://github.com/Utreti/AbntR/releases/latest/download/Modelo-AbntR.pdf

## Base técnica

Formato próprio sobre a classe `memoir`, sem dependência do abnTeX2.
Citações e referências pelo citeproc do Quarto, com o estilo CSL das
Bibliotecas da UFRGS (NBR 10520:2023 e NBR 6023:2025).

## Agradecimentos

Agradeço a Daniel Vartanian pelo projeto
[danielvartan/abnt](https://github.com/danielvartan/abnt), formato Quarto
para teses e dissertações segundo a ABNT, que inspirou a construção do
código deste modelo: a ideia de um formato Quarto próprio para a ABNT, a
organização do projeto em livro e o uso de metadados para montar os
elementos pré-textuais.

## Licença

O código do modelo é distribuído sob a licença MIT (arquivo `LICENSE`):
pode ser usado, copiado, modificado e redistribuído livremente, desde que
o aviso de copyright e a licença sejam mantidos nas cópias do modelo.

Os trabalhos escritos com o modelo (texto, dados, código de análise e o
PDF gerado) pertencem a quem os escreve e podem ser publicados sob a
licença que a pessoa ou a instituição preferir. Não é preciso citar nem
incluir a licença do modelo no trabalho.

O estilo de citação em
`_extensions/abntr/csl/associacao-brasileira-de-normas-tecnicas-ufrgs-initials.csl`
vem do projeto Citation Style Language e mantém a sua própria licença,
Creative Commons Attribution-ShareAlike 3.0, indicada dentro do arquivo.
