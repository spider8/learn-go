# Armadilhas do Learn Go

O que já custou tempo neste repositório. Leia antes de mexer no corretor, nos exemplos ou no
conteúdo.

## O go e as mensagens

- **O Go não tem código de erro.** O glossário (`ErrorGlossary.swift`) casa por trecho da
  mensagem, e a primeira entrada que casa vence. Uma entrada genérica (`cannot use`) precisa vir
  depois das específicas (`does not implement`, `overflows`), senão engole as outras. O teste
  `glossaryPrefersSpecificMessages` confere as três que já brigaram.
- **O mesmo erro sai com e sem cabeçalho.** Dentro do `go test -c` e do `go build`, as mensagens
  vêm depois de `# exercicio` (compilação) ou `# [exercicio]` (vet), com `./` antes do arquivo.
  O `go vet .` rodado sozinho não escreve cabeçalho nem `./`. O `Diagnostic.parse` recebe
  `vetIsWarning: true` quando a saída inteira é do vet; sem isso, os avisos do Rascunho viravam
  erros e sumiam do filtro.
- **Índice fora do array (compilação) e índice fora do slice (pânico) se parecem.** O compilador
  diz `invalid argument: index 5 out of bounds [0:3]`; o runtime, `index out of range [3] with
  length 3`. O padrão `out of range [` casava os dois: o da compilação ficou só com
  `out of bounds`.
- **`go test -c` passa o vet antes.** Um `Printf` com verbo trocado não deixa os testes rodarem,
  e o painel mostra isso como "não compila" com o texto explicando que foi o vet. Os exercícios
  de "Faça passar pelo go vet" dependem disso.
- **Mensagens com continuação.** `have (number)` / `want (int, int)` vêm em linhas recuadas com
  tab depois da mensagem; o parser junta à mensagem de cima.
- **A coluna do Go conta bytes.** O `^` do trecho converte para caracteres (e tab = 4 espaços)
  antes de desenhar, senão uma linha com acento desalinha a marca.
- **`int(7.9)` não compila.** Converter uma constante com casas para inteiro é erro
  (`truncated`); o exemplo do capítulo usa uma variável.

## Exemplos dos capítulos

- **O cabeçalho vai na mesma linha do começo.** `package main; import (...); func main() { ` fica
  na linha 1, para os números de linha dos erros baterem com os do bloco. Mas aí o trecho do erro
  e o Rascunho mostravam esse cabeçalho: `CodeExample.localize` tira o cabeçalho do trecho e
  corrige a coluna da linha 1, e `editable` dá ao Rascunho o programa formatado.
- **Declarações no meio de comandos soltos.** Um método não pode ficar dentro do `main`. Funções
  e tipos declarados num bloco com comandos soltos vão para depois do `main` (só essas linhas
  mudam de número). Um bloco só com `var`/`const`/`func`/`type` fica todo no nível do pacote,
  com um `main` vazio; um `var` seguido de comandos vai para dentro do `main`.
- **Imports automáticos ignoram comentários e textos.** `// strings.ToUpper` não importa
  `strings`; senão o exemplo não compila por import sobrando.

## Corretor

- **Pacote `main` sem `func main` compila no `go test`.** Os arquivos dos exercícios de escrever
  não precisam de `main`; os de prever precisam, porque rodam com `go build`.
- **Cada teste roda num processo próprio** (`./testes.bin -test.run ^TestX$`), com 3 s. Um laço
  infinito num teste não derruba os outros, e o `os.Exit` do aluno aparece como falha do teste
  em que aconteceu.
- **O primeiro `go test -c` de uma máquina leva uns 3 s** (compila a biblioteca padrão para o
  cache); os seguintes, menos de 0,2 s.
- **O `go vet` do `go test` é só um pedaço do vet.** Ele roda `printf`, `errorsas`, `tests` e
  poucos outros; `copylocks` (mutex copiado) fica de fora. Um exercício de consertar que dependa
  desse aviso passaria direto: o mutex copiado só aparece nos exemplos (`go,aviso`), que rodam o
  `go vet` inteiro.
- **`-race` precisa de clang.** Sem as Command Line Tools, o `/usr/bin/clang` é um atalho que
  abre o instalador da Apple. `Toolchain.raceAvailable` olha o clang de verdade; sem ele, os
  exercícios marcados com `race` rodam sem o detector. Por isso os testes de mutex disparam
  centenas de goroutines no mesmo dado, para a corrida aparecer no resultado mesmo assim. Uma
  resposta só com a leitura sem trava (`WrongAnswers/contador-seguro/so-escrita.go`) passa sem
  o detector: os testes do app rodam no Mac, que tem clang.
- **Deadlock é `fatal error`, não `panic`.** O corretor guarda os dois como pânico
  (`Panic.fatal` diz qual), então `should_panic` e `"panics": true` cobrem o deadlock.

## Interface

- **`VSplitView` desloca a primeira metade quando a segunda troca de tipo.** No Rascunho, a
  saída alternava entre estado vazio, progresso e resultado direto como filho do split; depois
  de carregar um exemplo e rodar, o editor descia e deixava uma faixa vazia em cima. Cada metade
  tem um `VStack` fixo em volta.
- **Texto com crases em `Text(String)` aparece com as crases.** Estados vazios e introduções que
  citam `go test` passam por `LocalizedStringKey`.

## Testar na VM

- A VM "macOS VM Go" não tem Homebrew nem senha de administrador à mão: o Go entra pelo tarball
  oficial em `~/sdk/go1.27.5`, que está na lista de lugares onde o app procura.
- A pasta `build/` fica compartilhada com a VM (somente leitura) como `learn-go-build`;
  `~/polimento/relancar.sh <argumentos>` copia o app de lá, tira a quarentena e abre. Depois de
  abrir, `osascript -e 'tell application "Learn Go" to activate'`, senão a janela fica atrás.
