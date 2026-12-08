// Apresentacao - Laboratorios GitHub Actions
// Gerar PDF: typst compile slides/main.typ slides/apresentacao.pdf
//
// Compatibilidade com Google Apresentacoes (PDF -> PPTX -> Google Slides):
// - Pagina 16:9, mesmo formato padrao do Google Apresentacoes.
// - Fontes disponiveis no Google Apresentacoes: Open Sans (texto) e
//   Liberation Mono (metricas iguais a Courier New) para codigo.
// - Somente cores solidas, sem transparencia, gradientes ou sombras.
// - Prints em PNG dentro de slides/prints/.

#let repo = "https://github.com/Felipemelo1994/trabGithubActions"
#let azul = rgb("#1f4e79")
#let cinza = rgb("#595959")

#set document(title: "Laboratorios GitHub Actions", author: "Felipemelo1994")
#set page(paper: "presentation-16-9", margin: (x: 1.6cm, y: 1.2cm), fill: white)
#set text(font: "Open Sans", size: 20pt, lang: "pt", fill: black)
#set par(justify: false)
#show raw: set text(font: "Liberation Mono", size: 1.1em)
#show link: set text(fill: azul)

#let titulo(corpo) = {
  set page(fill: azul)
  set text(fill: white)
  align(center + horizon, corpo)
}

#let slide(cabecalho, corpo) = {
  pagebreak(weak: true)
  block(width: 100%, below: 0.6cm, text(size: 28pt, weight: "bold", fill: azul, cabecalho))
  line(length: 100%, stroke: 2pt + azul)
  v(0.3cm)
  corpo
}

#let print(arquivo, legenda: none, altura: 70%) = figure(
  image("prints/" + arquivo, height: altura),
  caption: legenda,
)

#let branch(nome) = link(repo + "/tree/" + nome)[#repo/tree/#nome]

// ---------------------------------------------------------------------------

#titulo[
  #text(size: 40pt, weight: "bold")[Laboratorios GitHub Actions]
  #v(0.4cm)
  #text(size: 22pt)[Gerencia de Configuracao - Engenharia de Software]
  #v(1cm)
  #text(size: 18pt)[Felipemelo1994]
]

#slide[Repositorio][
  - Repositorio: #link(repo)[#repo]
  - Cada laboratorio esta em uma branch propria:
    - `lab01`, `lab02-ex01`, `lab02-ex02`, `lab03-ex01`, `lab03-ex02`, `lab04`
]

#slide[Laboratorio 01 - Exercicio 01][
  Workflow de ativacao manual (`workflow_dispatch`)

  Branch: #branch("lab01")

  // #print("lab01-ex01-execucao.png", legenda: [Workflow em execucao])
]
