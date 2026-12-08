// Apresentacao - Laboratorios GitHub Actions

#let repo = "https://github.com/Felipemelo1994/trabGithubActions"
#let azul = rgb("#1f4e79")
#let cinza = rgb("#595959")

#set document(title: "Laboratorios GitHub Actions", author: "Felipemelo1994")
#set page(paper: "presentation-16-9", margin: (x: 1.6cm, y: 1.2cm), fill: white)
#set text(font: "Open Sans", size: 20pt, lang: "pt", fill: black)
#set par(justify: false)
#set smartquote(enabled: false)
#show raw: set text(font: "Liberation Mono", size: 1.1em)
#show raw.where(block: true): set text(size: 14pt)
#show link: set text(fill: azul)

#let titulo(corpo) = {
  set page(fill: azul)
  set text(fill: white)
  align(center + horizon, corpo)
}

#let slide(cabecalho, corpo) = {
  pagebreak(weak: true)
  block(width: 100%, below: 0.6cm, text(
    size: 28pt,
    weight: "bold",
    fill: azul,
    cabecalho,
  ))
  line(length: 100%, stroke: 2pt + azul)
  v(0.3cm)
  corpo
}

#let print(arquivo, legenda: none, altura: 9.5cm) = layout(area => {
  let tamanho = measure(image("prints/" + arquivo))
  let escala = calc.min(area.width / tamanho.width, altura / tamanho.height)
  figure(
    box(stroke: 1pt + cinza, image("prints/" + arquivo, width: tamanho.width * escala)),
    caption: text(size: 14pt, fill: cinza, legenda),
    numbering: none,
    supplement: none,
  )
})

#let colunas(esquerda, direita, tamanho: 12pt, proporcao: (1fr, 1.15fr)) = {
  show raw.where(block: true): set text(size: tamanho)
  grid(columns: proporcao, gutter: 0.8cm, esquerda, direita)
}

#let branch(nome) = text(size: 17pt, link(repo + "/tree/" + nome)[#repo/tree/#nome])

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
  - Workflow `helloFlow.yml` com ativacao manual (`on: workflow_dispatch`)
  - Job `first-job` com os steps "Diga oi" e "Diga valeu"
  - Branch: #branch("lab01")

  ```yaml
  name: Hello Flow
  on: workflow_dispatch
  jobs:
    first-job:
      runs-on: ubuntu-latest
      steps:
        - name: Diga oi
          run: echo "Hello World!"
        - name: Diga valeu
          run: echo "Valeu - bye!"
  ```
]

#slide[Laboratorio 01 - Exercicio 01][
  #print("lab01-ex01-1.png", legenda: [Opcao de execucao manual: Run workflow na branch lab01])
]

#slide[Laboratorio 01 - Exercicio 01][
  #print("lab01-ex01-2.png", legenda: [Workflow em execucao: job first-job na fila (Queued)])
]

#slide[Laboratorio 01 - Exercicio 01][
  #print("lab01-ex01-3.png", legenda: [Execucao manual concluida com sucesso (Run workflow)])
]

#slide[Laboratorio 01 - Exercicio 01][
  #print("lab01-ex01-4.png", legenda: [Resumo da execucao: evento workflow_dispatch e job first-job])
]

#slide[Laboratorio 01 - Exercicio 01][
  #print("lab01-ex01-5.png", legenda: [Steps executados pelo job first-job])
]

#slide[Laboratorio 01 - Exercicio 02][
  - Workflow `helloFlow.yml` com ativacao programada (`on: schedule`)
  - Executa a cada 5 minutos (cron `*/5 * * * *`)
  - Branch: #branch("lab01")

  ```yaml
  name: Hello Flow
  on:
    schedule:
      - cron: '*/5 * * * *'
  jobs:
    first-job:
      runs-on: ubuntu-latest
      steps:
        - name: Diga oi
          run: echo "Hello World!"
        - name: Diga valeu
          run: echo "Valeu - bye!"
  ```
]

#slide[Laboratorio 01 - Exercicio 02][
  #print("lab01-ex02-1.png", legenda: [Sem o botao Run workflow: o workflow agora so e ativado pelo agendamento])
]

#slide[Laboratorio 01 - Exercicio 03][
  - Workflow `helloFlow.yml` com ativacao por evento (`on: push`)
  - Qualquer push no repositorio ativa o workflow, inclusive a edicao do proprio `.yml`
  - Branch: #branch("lab01")

  ```yaml
  name: Hello Flow
  on:
    push
  jobs:
    first-job:
      runs-on: ubuntu-latest
      steps:
        - name: Diga oi
          run: echo "Hello World!"
        - name: Diga valeu
          run: echo "Valeu - bye!"
  ```
]

#slide[Laboratorio 01 - Exercicio 03][
  #print("lab01-ex03-1.png", legenda: [Workflow em execucao (In progress), ativado pelo evento push])
]

#slide[Laboratorio 01 - Exercicio 03][
  #print("lab01-ex03-2.png", legenda: [O push do commit 27d9233 ativou o workflow automaticamente])
]

#slide[Laboratorio 01 - Exercicio 03][
  #print("lab01-ex03-3.png", legenda: [Arquivo do workflow usado na execucao: on: push])
]

#slide[Laboratorio 01 - Exercicio 03][
  #print("lab01-ex03-4.png", legenda: [Steps executados pelo job first-job])
]

#slide[Laboratorio 02 - Exercicio 01][
  - Projeto local (`package.json`, `app.js`, `.gitignore`) associado ao repositorio
  - Primeira versao do `build.yml`: workflow Simple Local com um step de echo
  - Branch: #branch("lab02-ex01")

  ```yaml
  name: Simple Local
  on: push
  jobs:
    first-job:
      runs-on: ubuntu-latest
      steps:
        - name: Diga oi
          run: echo "Hello World!"
  ```
]

#slide[Laboratorio 02 - Exercicio 01][
  #print("lab02-ex01-1.png", legenda: [Workflow Simple Local em execucao, ativado pelo push])
]

#slide[Laboratorio 02 - Exercicio 01][
  #print("lab02-ex01-2.png", legenda: [Execucao concluida com sucesso apos o push do projeto])
]

#slide[Laboratorio 02 - Exercicio 01][
  #print("lab02-ex01-3.png", legenda: [Step Diga oi executado: saida Hello World!])
]

#slide[Laboratorio 02 - Exercicio 01][
  - Segunda versao do `build.yml`: checkout do codigo e execucao do `app.js`
  - Job `build-node` executado dentro do container `node:18`

  ```yaml
  name: Simple Local
  on: push
  jobs:
    build-node:
      runs-on: ubuntu-latest
      container: node:18
      steps:
        - run: node --version
        - run: npm --version
        - uses: actions/checkout@v3
        - run: npm install
        - run: npm install --save moment
        - run: node app.js
  ```
]

#slide[Laboratorio 02 - Exercicio 01][
  #print("lab02-ex01-4.png", legenda: [Job build-node em execucao (In progress) no container node:18])
]

#slide[Laboratorio 02 - Exercicio 02][
  Branch: #branch("lab02-ex02")

  #colunas[
    - Projeto React pronto (`class02_02`) com lint, testes e build
    - Workflow `build01.yml` (Build V1): todos os passos em um unico job `deploy`
  ][
  ```yaml
  name: Build V1
  on: push
  jobs:
    deploy:
      runs-on: ubuntu-latest
      steps:
        - name: Get code
          uses: actions/checkout@v3
        - name: Install dependencies
          run: npm ci
        - name: Lint
          run: npm run lint
        - name: Test code
          run: npm run test
        - name: Build code
          run: npm run build
        - name: Deploy code
          run: echo "Deploying..."
  ```
  ]
]

#slide[Laboratorio 02 - Exercicio 02][
  #print("lab02-ex02-1.png", legenda: [Build V1 em execucao (In progress): job unico deploy])
]

#slide[Laboratorio 02 - Exercicio 02][
  #print("lab02-ex02-2.png", legenda: [Build V1 concluido: lint, testes, build e deploy com sucesso])
]

#slide[Laboratorio 02 - Exercicio 02][
  #colunas(tamanho: 11pt)[
    ```yaml
    name: Build V2
    on: push
    jobs:
      lint:
        runs-on: ubuntu-latest
        steps:
          - name: Get code
            uses: actions/checkout@v3
          - name: Install dependencies
            run: npm ci
          - name: Lint
            run: npm run lint
      test:
        needs: lint
        runs-on: ubuntu-latest
        steps:
          - name: Get code
            uses: actions/checkout@v3
          - name: Install dependencies
            run: npm ci
          - name: Test code
            run: npm run test
    ```
  ][
    #set text(size: 18pt)
    - Workflow `build02.yml` (Build V2): passos divididos em 3 jobs
    - Jobs encadeados com `needs`: `lint`, depois `test`, depois `deploy`
    - Build V1 e Build V2 sao ativados pelo mesmo push

    ```yaml
      deploy:
        needs: test
        runs-on: ubuntu-latest
        steps:
          - name: Get code
            uses: actions/checkout@v3
          - name: Install dependencies
            run: npm ci
          - name: Build code
            run: npm run build
          - name: Deploy code
            run: echo "Deploying..."
    ```
  ]
]

#slide[Laboratorio 02 - Exercicio 02][
  #print("lab02-ex02-3.png", legenda: [Build V2 em execucao: job lint rodando, test e deploy aguardando])
]

#slide[Laboratorio 02 - Exercicio 02][
  #print("lab02-ex02-4.png", legenda: [Build V2 concluido: jobs lint, test e deploy encadeados com sucesso])
]

#slide[Laboratorio 03 - Exercicio 01][
  Branch: #branch("lab03-ex01")

  #colunas(tamanho: 11pt, proporcao: (1fr, 1.5fr))[
    #set text(size: 18pt)
    - Projeto TypeScript com testes no Jest (`ts-jest`)
    - `npm test` executa `jest --coverage` e gera o relatorio de cobertura
    - Workflow `teste.yml` (Test Pipe) com matriz: Node 16.x e 18.x em paralelo
  ][
  ```yaml
  name: Test Pipe
  on: push
  jobs:
    build:
      runs-on: ubuntu-latest
      strategy:
        matrix:
          node-version: [16.x, 18.x]
      steps:
        - name: Checkout repository
          uses: actions/checkout@v3
        - name: Set up Node.js ${{ matrix.node-version }}
          uses: actions/setup-node@v3
          with:
            node-version: ${{ matrix.node-version }}
        - name: Install dependencies
          run: npm install
        - name: Run the tests
          run: npm test -- --coverage
  ```
  ]
]

#slide[Laboratorio 03 - Exercicio 01][
  #print("lab03-ex01-1.png", legenda: [Test Pipe em execucao: jobs build (16.x) e build (18.x) da matriz])
]

#slide[Laboratorio 03 - Exercicio 01][
  #print("lab03-ex01-2.png", legenda: [Test Pipe concluido: testes aprovados no Node 16.x e 18.x])
]
