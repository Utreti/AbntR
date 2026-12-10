--[[
abntr.lua

Pequenas conveniências de marcação para o formato abntr:

  [IBGE (2020).]{.fonte}   -> "Fonte: IBGE (2020)."  (abaixo de figura/tabela)
  [Texto.]{.nota}          -> "Nota: Texto."

No PDF, viram os comandos \fonte{} e \nota{} definidos em abntr.tex
(fonte reduzida, alinhamento único). Em outros formatos (HTML, DOCX),
o rótulo é inserido como texto simples.

Anexos: marque o título do primeiro anexo com {.anexo}:
  # Título do anexo {.anexo}    -> "ANEXO A – TÍTULO DO ANEXO"

Referências de obras consultadas offline (NBR 6023):
  "Disponível em:", "Acesso em:" e DOI só são exigidos para documentos
  consultados online. Por padrão, este filtro os omite em todas as
  referências, exceto páginas web, posts e bases de dados (tipos CSL
  webpage, post, post-weblog, dataset, software). Opções no _quarto.yml:
    manter-acesso-online: [chave1, chave2]  # obras lidas online
    referencias-online: todas               # desliga o filtro
]]

local function wrap(el, cmd, label)
  if quarto.doc.is_format("latex") then
    local out = pandoc.List({ pandoc.RawInline("latex", "\\" .. cmd .. "{") })
    out:extend(el.content)
    out:insert(pandoc.RawInline("latex", "}"))
    return out
  else
    local out = pandoc.List({ pandoc.Str(label), pandoc.Space() })
    out:extend(el.content)
    return pandoc.Span(out, el.attr)
  end
end

function Span(el)
  if el.classes:includes("fonte") then
    return wrap(el, "fonte", "Fonte:")
  elseif el.classes:includes("nota") then
    return wrap(el, "nota", "Nota:")
  end
end

-- ---------------------------------------------------------------------
-- Referências: omite URL, data de acesso e DOI de obras lidas offline.
-- Roda antes do citeproc; os campos continuam intactos no .bib/Zotero.
-- ---------------------------------------------------------------------
local TIPOS_ONLINE = { webpage = true, post = true, ["post-weblog"] = true,
                       dataset = true, software = true }

local function lista_meta(v)
  local t = {}
  if v == nil then return t end
  if type(v) == "table" and v.t == nil and #v > 0 then
    for _, x in ipairs(v) do t[pandoc.utils.stringify(x)] = true end
  else
    t[pandoc.utils.stringify(v)] = true
  end
  return t
end

-- ---------------------------------------------------------------------
-- Anexos: o primeiro título de capítulo marcado com {.anexo} recebe,
-- logo antes, o comando \anexos, que troca "APÊNDICE" por "ANEXO" e
-- reinicia as letras. Um bloco LaTeX no arquivo não basta: o Quarto
-- move o título do capítulo para antes dele.
-- ---------------------------------------------------------------------
local function marca_anexos(doc)
  if not quarto.doc.is_format("latex") then return end
  for i, b in ipairs(doc.blocks) do
    if b.t == "Header" and b.level == 1 and b.classes:includes("anexo") then
      doc.blocks:insert(i, pandoc.RawBlock("latex", "\\anexos"))
      return
    end
  end
end

function Pandoc(doc)
  marca_anexos(doc)
  local opcao = doc.meta["referencias-online"]
  if opcao ~= nil and pandoc.utils.stringify(opcao) == "todas" then return doc end
  local ok, refs = pcall(pandoc.utils.references, doc)
  if not ok or refs == nil or #refs == 0 then return doc end
  local manter = lista_meta(doc.meta["manter-acesso-online"])
  for _, r in ipairs(refs) do
    if not TIPOS_ONLINE[r.type] and not manter[r.id] then
      r.url = nil; r.URL = nil; r.accessed = nil; r.doi = nil; r.DOI = nil
    end
  end
  doc.meta.references = refs
  doc.meta.bibliography = nil
  return doc
end
