<p align="center"><img src="docs/icon.png" width="160" alt="Ícone do Learn Go"></p>

<h1 align="center">Learn Go</h1>

<p align="center"><em>Go com o compilador ao lado</em></p>

<p align="center"><a href="README.md">English</a> · <strong>Português</strong></p>

<p align="center">
Um app nativo para macOS para aprender Go lendo capítulos curtos, rodando cada exemplo<br>
e resolvendo exercícios corrigidos pelo <code>go test</code>, com o Go da sua máquina.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-26%2B-black?logo=apple" alt="macOS 26+">
  <img src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white" alt="Swift 6">
  <img src="https://img.shields.io/badge/SwiftUI-Liquid%20Glass-0A84FF" alt="SwiftUI">
  <img src="https://img.shields.io/badge/Go-1.25%2B-00ADD8?logo=go&logoColor=white" alt="Go 1.25+">
</p>

![Boas-vindas](docs/screenshots/pt-BR/welcome.png)

## O que tem dentro

- **17 capítulos**, de *Olá, Go* até *Enums*, passando por variáveis, formatação, funções, laços, structs, interfaces, erros, slices, mapas, ponteiros, pacotes, goroutines e canais, mutexes e genéricos. São 185 exemplos que rodam ali mesmo, 29 deles feitos para não compilar, e 9 desenhos da pilha e do heap.
- **76 exercícios** de quatro tipos: **Faça compilar**, em que o arquivo vem quebrado e o compilador diz o que fazer; **Implemente**, em que você escreve as funções até os 182 testes passarem; **Preveja**, em que você lê um programa e aposta no que o Go vai fazer antes de ver; e **Refatore**, em que o código já funciona e precisa continuar funcionando sem uma palavra, como `break` ou `switch`.
- **Rascunho:** um `main.go` só seu, para testar ideias e ler os erros do compilador e os avisos do `go vet` com calma.
- **Erros explicados:** as mensagens mais comuns do compilador, do `go vet` e do runtime (variável não usada, import sobrando, mapa `nil`, índice fora da slice, deadlock, mutex copiado e outras 29) trazem uma explicação curta em português ao lado da mensagem original.

O app inteiro existe em português do Brasil e em inglês: interface, capítulos, exercícios, testes e explicações. O menu **Idioma** troca na hora, e cada idioma guarda o seu progresso. Na primeira abertura, o app segue o primeiro idioma preferido do macOS (qualquer variante de português abre em português; o resto, em inglês). Nada sai da sua máquina: o app chama o `go` local, sem internet e sem baixar módulos.

## Capítulos

Cada capítulo é uma leitura em serifa, numa coluna estreita. Os blocos de Go têm **Executar**: o `go` compila e roda o exemplo, e a saída aparece embaixo, com o tempo de compilação e de execução. Os exemplos que não compilam de propósito têm **Compilar** e mostram o erro, que é o assunto do parágrafo, apontando a linha do bloco. Os exemplos não precisam de `package` nem de `import`: o app acrescenta o que falta. Qualquer exemplo pode ser aberto no Rascunho como um programa completo.

![Capítulo Arrays e slices, com um exemplo rodado e outro com erro](docs/screenshots/pt-BR/chapter.png)

Nos capítulos de funções, structs, slices e ponteiros, desenhos mostram a pilha e o heap: os quadros de cada função, os ponteiros como setas, e as slices como janelas sobre o mesmo array. É assim que o capítulo de slices mostra por que dois `append` sobre a mesma base podem escrever no mesmo lugar.

![Desenho da pilha e do heap: dois append que escrevem no mesmo array](docs/screenshots/pt-BR/memory.png)

## Exercícios

Cada exercício é um arquivo `.go`. **⌘↩** compila o arquivo com os testes (o `go test` passa também pelo `go vet`) e roda cada teste num processo próprio, com prazo de 3 segundos: um laço sem fim num teste não leva os outros junto. Quando o arquivo não compila, os testes nem rodam e o painel mostra os erros em ordem, cada um com um link para a linha. Quando um teste falha, o app mostra o valor esperado e o obtido, o pânico com a linha do seu arquivo e o que o seu código imprimiu.

![Exercício Um contador para muitas goroutines, com um teste que pega a corrida de dados](docs/screenshots/pt-BR/exercise.png)

Os exercícios do capítulo de mutexes rodam com o detector de corridas (`-race`) quando as Command Line Tools da Apple estão instaladas. Sem elas, rodam sem o detector, com centenas de goroutines disputando o mesmo dado, o que quase sempre faz a corrida aparecer no resultado.

As dicas abrem uma de cada vez. A solução fica a um clique, com confirmação, e pode ser carregada no editor ou só comparada com a sua.

| Capítulo | Exercício | Tipo | O que pratica |
| --- | --- | --- | --- |
| 1 | Olá, nome | Implemente | uma função que devolve texto |
| 1 | Uma conta esquecida | Faça compilar | variável declarada e não usada |
| 1 | Um import a mais | Preveja | imports não usados |
| 2 | Variáveis sem valor | Preveja | o valor zero de cada tipo |
| 2 | Declarar duas vezes | Faça compilar | a diferença entre `:=` e `=` |
| 2 | Média de três notas | Implemente | conversão explícita entre `int` e `float64` |
| 2 | Estádio pequeno demais | Faça compilar | o tamanho dos tipos inteiros |
| 3 | Etiqueta de preço | Implemente | `fmt.Sprintf` com largura e casas decimais |
| 3 | Verbos trocados | Faça compilar | o `go vet` confere os verbos do `Printf` |
| 3 | Quantos caracteres tem café? | Preveja | `len` de uma string e de `[]rune` |
| 3 | Contar letras, e não bytes | Implemente | `len` conta bytes; runas contam letras |
| 4 | Número como condição | Preveja | o `if` só aceita `bool` |
| 4 | De nota a conceito | Implemente | `switch` sem expressão e a ordem dos casos |
| 4 | Uma variável que acaba cedo | Faça compilar | o escopo da instrução inicial do `if` |
| 4 | Cair no caso de baixo | Preveja | o `switch` não continua sozinho, só com `fallthrough` |
| 4 | Frete sem else | Refatore | sair cedo em vez de aninhar |
| 5 | Quociente, resto e ok | Implemente | vários resultados e sair cedo |
| 5 | Dois valores, uma variável | Faça compilar | receber todos os resultados de uma função |
| 5 | Três refeições | Preveja | a ordem do `defer` e quando os argumentos são calculados |
| 5 | Uma função depois da outra | Implemente | funções como parâmetros e como resultado |
| 5 | Um total que se lembra | Implemente | closures guardam estado entre chamadas |
| 6 | Posições que pulam | Preveja | o `for range` sobre uma string anda de runa em runa |
| 6 | A posição que ninguém usa | Faça compilar | descartar a posição do `range` com `_` |
| 6 | De trás para a frente | Implemente | percorrer runas com `for range` |
| 6 | A condição no lugar certo | Refatore | `for` com condição em vez de `for` com `break` |
| 6 | Adiado dentro do laço | Preveja | a variável do laço é nova a cada volta |
| 7 | Reuniões que se cruzam | Implemente | métodos com receptor por valor |
| 7 | Tem uma Pessoa, não é uma Pessoa | Faça compilar | embutir não é herdar |
| 7 | O placar copiado | Preveja | atribuir uma struct copia todos os campos |
| 7 | Os mesmos campos, outra ordem | Preveja | alinhamento e preenchimento dos campos |
| 7 | O envelope | Implemente | campos promovidos de uma struct embutida |
| 8 | Quase uma Forma | Faça compilar | satisfazer uma interface exige a assinatura exata |
| 8 | Reais na tela | Implemente | satisfazer `fmt.Stringer` |
| 8 | Qualquer coisa vira texto | Implemente | switch de tipos, inclusive o `case nil` |
| 8 | Um preço que parecia decimal | Preveja | a asserção de tipo sem `ok` |
| 8 | Cada forma cuida da sua área | Refatore | trocar um switch de tipos por um método de interface |
| 9 | Divisão que pode falhar | Implemente | devolver um `error` junto com o resultado |
| 9 | O erro jogado fora | Preveja | o resultado de uma conversão que falhou |
| 9 | Um valor a menos no return | Faça compilar | toda saída de uma função `(int, error)` devolve os dois |
| 9 | Ler uma porta | Implemente | embrulhar com `%w` e erros sentinela |
| 9 | Erro embrulhado não é igual | Implemente | `errors.Is` em vez de `==` |
| 10 | O maior da lista | Implemente | percorrer uma slice e o caso da slice vazia |
| 10 | Dois append, um array | Preveja | o `append` escreve no mesmo array quando sobra capacidade |
| 10 | Só os pares | Implemente | montar uma slice nova com `append` |
| 10 | O append que se perdeu | Faça compilar | o resultado do `append` precisa ser guardado |
| 10 | Inverter no lugar | Implemente | uma função altera os elementos de quem chamou |
| 11 | Contar palavras | Implemente | contar com `m[k]++` |
| 11 | Chave que não compara | Faça compilar | a chave de um mapa precisa ser comparável |
| 11 | Zero ou ausente | Implemente | `v, ok := m[k]` |
| 11 | O mapa que não foi criado | Preveja | ler um mapa `nil` funciona; escrever, não |
| 11 | Agrupar pela inicial | Implemente | mapa de slices e `append` numa slice `nil` |
| 12 | Trocar dois valores | Implemente | alterar variáveis de quem chamou por ponteiros |
| 12 | O aniversário que não pegou | Preveja | receptor por valor recebe uma cópia |
| 12 | Quem tem o método | Faça compilar | métodos com receptor ponteiro e interfaces |
| 12 | Um contador que conta | Implemente | escolher o receptor de cada método |
| 12 | Usuário que pode faltar | Implemente | conferir `nil` antes de seguir um ponteiro |
| 13 | Minúscula não sai do pacote | Faça compilar | só nomes com maiúscula são exportados |
| 13 | Quem roda primeiro | Preveja | variáveis do pacote, `init` e `main` |
| 13 | Título vira endereço | Implemente | `strings.Fields`, `ToLower` e `Join` |
| 13 | Ano bissexto | Implemente | uma regra com exceções, testada por tabela |
| 14 | Somar em duas metades | Implemente | goroutines devolvendo resultado por um canal |
| 14 | Ninguém do outro lado | Preveja | o envio num canal sem buffer espera um recebedor |
| 14 | O range que não termina | Implemente | quem envia fecha o canal |
| 14 | Com prazo | Implemente | `select` com `time.After` |
| 15 | Um contador para muitas goroutines | Implemente | proteger um campo com `sync.Mutex` |
| 15 | Lista de presença | Implemente | um mapa compartilhado precisa de trava |
| 15 | A trava que ninguém soltou | Preveja | um `Lock` sem `Unlock` trava o próximo `Lock` |
| 15 | Saque sem saldo negativo | Implemente | conferir e alterar dentro da mesma trava |
| 16 | Filtrar qualquer lista | Implemente | uma função genérica com outra função como argumento |
| 16 | Comparar o que não se compara | Faça compilar | a restrição `any` não garante operadores |
| 16 | Uma fila de qualquer coisa | Implemente | um tipo genérico com métodos |
| 16 | Reais não é float64 | Preveja | o `~` numa restrição |
| 17 | Dias com nome | Implemente | um método `String` para um enum |
| 17 | O que vale cada constante | Preveja | `iota`, linhas repetidas e o `_` |
| 17 | Tamanho que vem de fora | Implemente | converter texto num enum, com validação |
| 17 | Permissões em bits | Implemente | opções combinadas com `1 << iota`, `\|` e `&` |

Num **Preveja**, o programa é só para ler. Depois da resposta, o app diz se você acertou, explica por quê e compila o programa de verdade, com a saída, o erro ou o pânico ao lado da explicação. Num **Refatore**, as palavras proibidas (fora de comentários e textos entre aspas) recusam a resposta antes de compilar, com a linha de cada uma.

![Um exercício Preveja respondido errado, com a explicação e a saída do programa](docs/screenshots/pt-BR/predict.png)

## Rascunho

![O Rascunho com o exemplo de goroutines e um canal](docs/screenshots/pt-BR/playground.png)

O Rascunho compila o `main.go` com `go build`, como um `go run`, e roda o `go vet` junto: o que ele aponta aparece como aviso, e o programa roda assim mesmo. Só a biblioteca padrão está disponível, a entrada padrão chega vazia e o programa é interrompido depois de 5 segundos. O código fica salvo entre uma abertura e outra.

## Como rodar

Requisitos: macOS 26 ou mais novo, Xcode 26 (ou o Swift 6.2) e o Go 1.25 ou mais novo, pelo Homebrew ou pelo instalador de [go.dev/dl](https://go.dev/dl/):

```bash
brew install go
```

O app procura o `go` em `$GOROOT/bin`, `/usr/local/go/bin`, `/opt/homebrew/bin`, `/usr/local/bin` e `~/sdk/go1.*/bin`. Sem ele, os capítulos continuam legíveis, e a tela de boas-vindas mostra como instalar e um botão para procurar de novo. Um Go mais velho que 1.25 também é avisado. O detector de corridas dos exercícios de mutex precisa das Command Line Tools da Apple (`xcode-select --install`); sem elas, esses exercícios rodam sem ele.

```bash
cd learn-go && ./build.sh run
```

O `build.sh` compila em release, compila o ícone e monta `build/Learn Go.app`. Com `run`, também abre o app. Dá para abrir direto numa tela, como `./build.sh run -route exercise:porta` ou `-route chapter:slices`. Os outros argumentos estão no começo do `build.sh`: `-lang en` ou `-lang pt` (abre naquele idioma só nesta execução, sem mudar o escolhido no menu), `-appearance light`, `-window 1160x732`, `-test solution` (roda os testes ao abrir, sem gravar no progresso) e `-toolchain missing` ou `-toolchain old` (finge que o Go não está instalado, ou que é velho demais).

A janela precisa de pelo menos 1160 × 732 pt com a barra lateral e o painel abertos.

O progresso (o código de cada exercício, as dicas abertas, os capítulos lidos e o Rascunho) fica em `~/Library/Application Support/LearnGo/`, em `progresso.json` para o português e `progress-en.json` para o inglês. **Learn Go › Zerar o progresso…** apaga o progresso do idioma atual depois de uma confirmação.

### Testes

```bash
swift test
```

Com o Go instalado, os 53 testes (alguns repetidos para cada exercício ou idioma) conferem, nos dois idiomas, que:

- a solução de cada exercício passa em todos os testes, e o código inicial não (nos **Implemente** ele compila e falha; nos **Faça compilar** não compila, e a mensagem que a dica cita é a que o compilador dá; nos **Refatore** usa a palavra proibida);
- 60 respostas erradas plausíveis por idioma, em 40 exercícios, falham em pelo menos um teste ou são recusadas;
- a resposta certa de cada **Preveja** é o que o Go faz com o programa: o mesmo erro, a mesma saída ou o mesmo pânico;
- cada exemplo dos capítulos faz o que o texto diz: compila e roda, não compila (com o erro que o texto cita), entra em pânico ou recebe um aviso do `go vet`, conforme a marcação do bloco;
- os erros de um exemplo apontam a linha que aparece no bloco, mesmo quando o app reorganizou o programa para compilar;
- todo desenho de memória dos capítulos se lê sem erro, e todo título de seção é de segundo nível;
- um laço sem fim é interrompido, num programa e num teste;
- os erros do compilador e do `go vet`, os pânicos, os deadlocks e as comparações dos testes são lidos da saída do `go`;
- o inglês e o português têm os mesmos capítulos, seções, exemplos (com as mesmas marcações), exercícios, testes, dicas e respostas dos **Preveja**, e nenhum dos dois tem frases esquecidas do outro idioma;
- o idioma da primeira abertura vem das preferências do macOS, e o glossário de erros tem as mesmas entradas nos dois idiomas.

Sem o Go, os testes que precisam dele são pulados.

## Atalhos

| Atalho | Ação |
| --- | --- |
| ⌘↩ | Testar o exercício (ou responder, num **Preveja**), ou executar o Rascunho |
| ⌘[ e ⌘] | Exercício anterior e próximo |
| ⌥⌘0 | Mostrar ou esconder o painel |
| ⌘+, ⌘− e ⌘0 | Aumentar, diminuir e voltar o tamanho do texto |

## Organização

```
Sources/GoCore/        o núcleo, sem interface: acha o go, compila, roda e lê a saída
  Toolchain.swift        onde está o go, a versão e o ambiente com que ele é chamado
  GoRunner.swift         os testes dos exercícios, o Rascunho e os exemplos
  Diagnostic.swift       erros do compilador e avisos do go vet
  ErrorGlossary.swift    as explicações das mensagens mais comuns, em português e em inglês
  Example.swift          os blocos de código dos capítulos e o programa montado a partir deles
  Course.swift           capítulos e exercícios lidos de Resources/<idioma>/
  AppLanguage.swift      os dois idiomas e em qual abrir
  MemoryDiagram.swift    o formato dos desenhos da pilha e do heap
  Highlighter.swift      as cores do código Go
Sources/LearnGo/       o app em SwiftUI
Resources/pt/, en/     o curso em cada idioma, com os mesmos ids:
  chapters/              os capítulos em Markdown e o índice
  exercises/             cada exercício: enunciado, código inicial, solução e testes
Tests/GoCoreTests/     os testes do núcleo e as respostas erradas de cada exercício (WrongAnswers/pt e en)
Icon/                  o ícone em camadas (Icon Composer) e o script que o compila
```

### Os blocos dos capítulos

A linha de abertura de um bloco diz o que o app faz com ele. As marcações são as mesmas nos dois idiomas:

| Marcação | O que acontece |
| --- | --- |
| ` ```go ` | Compila e roda, com **Executar** |
| ` ```go,compile_fail,erro:<trecho> ` | Não pode compilar, e o primeiro erro precisa conter o trecho |
| ` ```go,should_panic ` | Roda e termina em pânico (ou num deadlock) |
| ` ```go,aviso ` | Compila e roda, e o `go vet` precisa reclamar |
| ` ```go,ignore ` e ` ```text ` | Só para ler |
| ` ```memoria ` | Um desenho da pilha e do heap |

Linhas que começam com `# ` rodam, mas não aparecem.

## Inspiração

O conteúdo é original, em português e em inglês, e foi escrito tendo como referência a [especificação](https://go.dev/ref/spec) e a [documentação](https://go.dev/doc/) do Go, o [Tour of Go](https://go.dev/tour/), o [Effective Go](https://go.dev/doc/effective_go) e projetos que ensinam Go com exercícios, como o [golings](https://github.com/mauricioabreu/golings) e o [Learn Go with Tests](https://quii.gitbook.io/learn-go-with-tests).

## Licença

MIT. Veja [LICENSE](LICENSE).
