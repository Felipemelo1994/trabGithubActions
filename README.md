# Laboratórios GitHub Actions

## Descrição da Atividade

Criar uma apresentação com os comprovantes de implementação e de execução dos workflows sugeridos nos exercícios dos laboratórios.

## Condicao

Para cada exercício, devem ser apresentados:

1. **Prints da execução do workflow**
   - Workflow em execução.
   - Workflow finalizado.
   - Podem ser registrados vários momentos, inclusive os steps sendo cumpridos.
2. **Link do repositório no GitHub** onde o exercício foi realizado.

## Observações Importantes

- **Laboratório 04:** a parte do Google Cloud é opcional, mas é recomendada a leitura do texto para entender o processo de integração com o Google Cloud. O exercício deve ser feito até a parte da build da imagem Docker.
- **Formato de entrega:** os slides devem ser entregues no Google Presentation. Não serão aceitos arquivos PDF, PPT, PPTX ou outros formatos. Todo o conteúdo deve estar em uma única apresentação.
- **Acesso:** lembre-se de liberar o acesso à apresentação.
- **Repositórios:** os repositórios das atividades no GitHub devem ser públicos.

## Organização do Repositório

Cada exercício fica em uma branch própria, criada sem histórico em comum com a `main`, para que os workflows de um laboratório não sejam executados nos outros.

| Branch       | Conteúdo                                             |
| ------------ | ---------------------------------------------------- |
| `main`       | Descrição da atividade e slides (`slides/main.typ`)  |
| `lab01`      | Laboratório 01: workflows manual, agendado e por push |
| `lab02-ex01` | Laboratório 02, Exercício 01: projeto Node simples    |
| `lab02-ex02` | Laboratório 02, Exercício 02: Build V1 e Build V2     |
| `lab03-ex01` | Laboratório 03, Exercício 01: testes com Jest         |
| `lab03-ex02` | Laboratório 03, Exercício 02: build de imagem Docker  |
| `lab04`      | Laboratório 04: pipeline com condicionais e Docker    |

## Slides

```sh
typst compile slides/main.typ slides/apresentacao.pdf
```

Os prints ficam em `slides/prints/`. O PDF gerado deve ser convertido para PPTX e importado no Google Apresentações.

## Checklist de Entrega

- [ ] Prints de cada workflow em execução
- [ ] Prints de cada workflow finalizado
- [ ] Link do repositório público de cada exercício
- [ ] Laboratório 04 concluído até a build da imagem Docker
- [ ] Apresentação única no Google Presentation
- [ ] Acesso à apresentação liberado
