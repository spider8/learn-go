<p align="center"><img src="docs/icon.png" width="160" alt="Learn Go icon"></p>

<h1 align="center">Learn Go</h1>

<p align="center"><em>Go with the compiler at your side</em></p>

<p align="center"><strong>English</strong> · <a href="README.pt-BR.md">Português</a></p>

<p align="center">
A native macOS app for learning Go by reading short chapters, running every example<br>
and solving exercises graded by <code>go test</code>, with the Go on your machine.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-26%2B-black?logo=apple" alt="macOS 26+">
  <img src="https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white" alt="Swift 6">
  <img src="https://img.shields.io/badge/SwiftUI-Liquid%20Glass-0A84FF" alt="SwiftUI">
  <img src="https://img.shields.io/badge/Go-1.25%2B-00ADD8?logo=go&logoColor=white" alt="Go 1.25+">
</p>

![Welcome](docs/screenshots/welcome.png)

## What's inside

- **17 chapters**, from *Hello, Go* to *Enums*, by way of variables, formatting, functions, loops, structs, interfaces, errors, slices, maps, pointers, packages, goroutines and channels, mutexes and generics. There are 185 examples that run right there, 29 of them made to fail to compile, and 9 drawings of the stack and the heap.
- **76 exercises** of four kinds: **Make it compile**, where the file starts out broken and the compiler tells you what to do; **Implement**, where you write the functions until the 182 tests pass; **Predict**, where you read a program and bet on what Go will do before you see it; and **Refactor**, where the code already works and has to keep working without a given word, such as `break` or `switch`.
- **Playground:** a `main.go` of your own, for trying ideas and reading compiler errors and `go vet` warnings at your own pace.
- **Errors explained:** the most common messages from the compiler, `go vet` and the runtime (unused variable, unused import, nil map, index out of range, deadlock, copied mutex and 29 others) come with a short explanation next to the original message.

The whole app exists in English and in Brazilian Portuguese: interface, chapters, exercises, tests and explanations. The **Language** menu switches on the spot, and each language keeps its own progress. On first launch the app follows the first preferred language in macOS (any Portuguese variant opens in Portuguese; everything else, in English). Nothing leaves your machine: the app calls your local `go`, with no internet access and no module downloads.

## Chapters

Each chapter is a serif read in a narrow column. Go blocks have **Run**: `go` compiles and runs the example, and the output shows up below it, with the compile and run times. Examples that fail to compile on purpose have **Compile** and show the error, which is what the paragraph is about, pointing at the line in the block. Examples don't need a `package` or `import` line: the app adds what's missing. Any example can be opened in the Playground as a complete program.

![The Arrays and slices chapter, with one example run and another with an error](docs/screenshots/chapter.png)

In the chapters on functions, structs, slices and pointers, drawings show the stack and the heap: each function's frame, pointers as arrows, and slices as windows onto the same array. That is how the slices chapter shows why two `append` calls on the same base can write to the same place.

![Stack and heap drawing: two appends that write to the same array](docs/screenshots/memory.png)

## Exercises

Each exercise is a `.go` file. **⌘↩** compiles the file with its tests (`go test` also runs `go vet`) and runs each test in its own process, with a 3-second limit: an infinite loop in one test doesn't take the others down with it. When the file doesn't compile, the tests don't run at all and the panel lists the errors in order, each with a link to its line. When a test fails, the app shows the expected value and the actual one, the panic with the line in your file and what your code printed.

![The exercise A counter for many goroutines, with a test that catches the data race](docs/screenshots/exercise.png)

The exercises in the mutexes chapter run with the race detector (`-race`) when Apple's Command Line Tools are installed. Without them, they run without the detector, with hundreds of goroutines fighting over the same data, which almost always makes the race show up in the result.

Hints open one at a time. The solution is one click away, with a confirmation, and can be loaded into the editor or just compared with yours.

| Chapter | Exercise | Kind | What it practices |
| --- | --- | --- | --- |
| 1 | Hello, name | Implement | a function that returns text |
| 1 | A forgotten calculation | Make it compile | variable declared and not used |
| 1 | One import too many | Predict | unused imports |
| 2 | Variables without a value | Predict | the zero value of each type |
| 2 | Declaring twice | Make it compile | the difference between `:=` and `=` |
| 2 | Average of three grades | Implement | explicit conversion between `int` and `float64` |
| 2 | A stadium too small | Make it compile | the size of integer types |
| 3 | Price tag | Implement | `fmt.Sprintf` with width and decimal places |
| 3 | Swapped verbs | Make it compile | `go vet` checks the `Printf` verbs |
| 3 | How many characters are in café? | Predict | `len` of a string and of a `[]rune` |
| 3 | Counting letters, not bytes | Implement | `len` counts bytes; runes count letters |
| 4 | A number as a condition | Predict | `if` only accepts `bool` |
| 4 | From score to letter grade | Implement | `switch` with no expression and the order of the cases |
| 4 | A variable that ends too soon | Make it compile | the scope of the `if` init statement |
| 4 | Falling into the case below | Predict | `switch` doesn't carry on by itself, only with `fallthrough` |
| 4 | Shipping without else | Refactor | returning early instead of nesting |
| 5 | Quotient, remainder and ok | Implement | several results and returning early |
| 5 | Two values, one variable | Make it compile | receiving all the results of a function |
| 5 | Three meals | Predict | the order of `defer` and when the arguments are evaluated |
| 5 | One function after the other | Implement | functions as parameters and as results |
| 5 | A total that remembers | Implement | closures keep state between calls |
| 6 | Positions that skip | Predict | `for range` over a string goes rune by rune |
| 6 | The position nobody uses | Make it compile | discarding the `range` position with `_` |
| 6 | Back to front | Implement | walking through runes with `for range` |
| 6 | The condition in the right place | Refactor | `for` with a condition instead of `for` with `break` |
| 6 | Deferred inside the loop | Predict | the loop variable is new on every iteration |
| 7 | Meetings that overlap | Implement | methods with value receivers |
| 7 | Has a Person, is not a Person | Make it compile | embedding is not inheritance |
| 7 | The copied score | Predict | assigning a struct copies every field |
| 7 | Same fields, different order | Predict | field alignment and padding |
| 7 | The envelope | Implement | promoted fields of an embedded struct |
| 8 | Almost a Shape | Make it compile | satisfying an interface takes the exact signature |
| 8 | Dollars on the screen | Implement | satisfying `fmt.Stringer` |
| 8 | Anything becomes text | Implement | type switch, including `case nil` |
| 8 | A price that looked like a decimal | Predict | the type assertion without `ok` |
| 8 | Each shape takes care of its own area | Refactor | replacing a type switch with an interface method |
| 9 | A division that can fail | Implement | returning an `error` along with the result |
| 9 | The error thrown away | Predict | the result of a conversion that failed |
| 9 | One value short in the return | Make it compile | every exit of an `(int, error)` function returns both |
| 9 | Reading a port | Implement | wrapping with `%w` and sentinel errors |
| 9 | A wrapped error isn't equal | Implement | `errors.Is` instead of `==` |
| 10 | The largest in the list | Implement | walking a slice and the empty-slice case |
| 10 | Two appends, one array | Predict | `append` writes into the same array when there is spare capacity |
| 10 | Only the even ones | Implement | building a new slice with `append` |
| 10 | The append that got lost | Make it compile | the result of `append` has to be kept |
| 10 | Reverse in place | Implement | a function changes the caller's elements |
| 11 | Counting words | Implement | counting with `m[k]++` |
| 11 | A key that doesn't compare | Make it compile | a map key has to be comparable |
| 11 | Zero or missing | Implement | `v, ok := m[k]` |
| 11 | The map that was never created | Predict | reading a `nil` map works; writing doesn't |
| 11 | Grouping by initial | Implement | a map of slices and `append` on a `nil` slice |
| 12 | Swapping two values | Implement | changing the caller's variables through pointers |
| 12 | The birthday that didn't stick | Predict | a value receiver gets a copy |
| 12 | Who has the method | Make it compile | pointer receiver methods and interfaces |
| 12 | A counter that counts | Implement | choosing the receiver of each method |
| 12 | A user who may be missing | Implement | checking `nil` before following a pointer |
| 13 | Lowercase doesn't leave the package | Make it compile | only names with a capital letter are exported |
| 13 | Who runs first | Predict | package variables, `init` and `main` |
| 13 | A title becomes an address | Implement | using the standard library: `strings.Fields`, `ToLower` and `Join` |
| 13 | Leap year | Implement | a rule with exceptions, tested with a table |
| 14 | Adding up in two halves | Implement | goroutines returning a result through a channel |
| 14 | Nobody on the other end | Predict | a send on an unbuffered channel waits for a receiver |
| 14 | The range that never ends | Implement | the sender closes the channel |
| 14 | With a deadline | Implement | `select` with `time.After` |
| 15 | A counter for many goroutines | Implement | protecting a field with `sync.Mutex` |
| 15 | Attendance list | Implement | a shared map needs a lock |
| 15 | The lock nobody released | Predict | a `Lock` without an `Unlock` blocks the next `Lock` |
| 15 | Withdrawals without a negative balance | Implement | checking and changing inside the same lock |
| 16 | Filter any list | Implement | a generic function with another function as an argument |
| 16 | Comparing what can't be compared | Make it compile | the `any` constraint doesn't guarantee operators |
| 16 | A queue of anything | Implement | a generic type with methods |
| 16 | Dollars is not float64 | Predict | the `~` in a constraint |
| 17 | Days with names | Implement | a `String` method for an enum |
| 17 | What each constant is worth | Predict | `iota`, repeated lines and `_` |
| 17 | A size from outside | Implement | converting text into an enum, with validation |
| 17 | Permissions in bits | Implement | options combined with `1 << iota`, `\|` and `&` |

In a **Predict** exercise, the program is read-only. Once you answer, the app shows whether you got it right, explains why and compiles the program for real, with the output, the error or the panic next to the explanation. In a **Refactor**, the forbidden words (outside comments and quoted strings) reject the answer before it compiles, with the line of each one.

![A Predict exercise answered wrong, with the explanation and the program's output](docs/screenshots/predict.png)

## Playground

![The Playground with the goroutines and channel sample](docs/screenshots/playground.png)

The Playground compiles `main.go` with `go build`, like `go run`, and runs `go vet` along with it: what vet points out shows up as a warning, and the program runs anyway. Only the standard library is available, standard input is empty and the program is stopped after 5 seconds. The code is saved between launches.

## Running it

Requirements: macOS 26 or later, Xcode 26 (or the Swift 6.2 toolchain) and Go 1.25 or later, from Homebrew or from the installer at [go.dev/dl](https://go.dev/dl/):

```bash
brew install go
```

The app looks for `go` in `$GOROOT/bin`, `/usr/local/go/bin`, `/opt/homebrew/bin`, `/usr/local/bin` and `~/sdk/go1.*/bin`. Without it, the chapters can still be read, and the welcome screen shows how to install it and a button to look again. A Go older than 1.25 gets a warning too. The race detector in the mutex exercises needs Apple's Command Line Tools (`xcode-select --install`); without them, those exercises run without it.

```bash
git clone https://github.com/spider8/learn-go.git
```

```bash
cd learn-go && ./build.sh run
```

`build.sh` compiles in release mode, compiles the icon and assembles `build/Learn Go.app`. With `run`, it also opens the app. You can open straight into a screen, for example `./build.sh run -route exercise:porta` or `-route chapter:slices` (the ids are the same in both languages). The other arguments are in the header of `build.sh`: `-lang en` or `-lang pt` (opens in that language for this run only, without changing the one picked in the menu), `-appearance light`, `-window 1160x732`, `-test solution` (runs the tests on launch, without saving to your progress) and `-toolchain missing` or `-toolchain old` (pretends Go isn't installed, or is too old).

The window needs at least 1160 × 732 pt with the sidebar and the panel open.

Progress (each exercise's code, opened hints, chapters read and the Playground) is kept in `~/Library/Application Support/LearnGo/`, in `progress-en.json` for English and `progresso.json` for Portuguese. **Learn Go › Reset Progress…** erases the current language's progress after a confirmation.

### Tests

```bash
swift test
```

With Go installed, the 53 tests (some repeated for each exercise or language) check, in both languages, that:

- each exercise's solution passes every test, and the starter code doesn't (in **Implement** exercises it compiles and fails; in **Make it compile** it doesn't compile, and the message the hint quotes is the one the compiler gives; in **Refactor** it uses the forbidden word);
- 60 plausible wrong answers per language, in 40 exercises, fail at least one test or are rejected;
- the right answer to each **Predict** is what Go does with the program: the same error, the same output or the same panic;
- each chapter example does what the text says: it compiles and runs, doesn't compile (with the error the text quotes), panics or gets a `go vet` warning, according to the block's tag;
- an example's errors point at the line shown in the block, even when the app rearranged the program to compile it;
- every memory drawing in the chapters parses without errors, and every section heading is second-level;
- an infinite loop is stopped, both in a program and in a test;
- compiler and `go vet` errors, panics, deadlocks and the tests' comparisons are read from `go`'s output;
- English and Portuguese have the same chapters, sections, examples (with the same tags), exercises, tests, hints and Predict answers, and neither has sentences left over from the other language;
- the language on first launch comes from the macOS preferences, and the error glossary has the same entries in both languages.

Without Go, the tests that need it are skipped.

## Shortcuts

| Shortcut | Action |
| --- | --- |
| ⌘↩ | Test the exercise (or answer, in a **Predict**), or run the Playground |
| ⌘[ and ⌘] | Previous and next exercise |
| ⌥⌘0 | Show or hide the panel |
| ⌘+, ⌘− and ⌘0 | Make text bigger, smaller and back to normal |

## Layout

```
Sources/GoCore/        the core, with no UI: finds go, compiles, runs and reads the output
  Toolchain.swift        where go is, its version and the environment it's called with
  GoRunner.swift         exercise tests, the Playground and the examples
  Diagnostic.swift       compiler errors and go vet warnings
  ErrorGlossary.swift    explanations of the most common messages, in English and Portuguese
  Example.swift          the chapters' code blocks and the program built from them
  Course.swift           chapters and exercises read from Resources/<language>/
  AppLanguage.swift      the two languages and which one to open in
  MemoryDiagram.swift    the format of the stack and heap drawings
  Highlighter.swift      Go syntax highlighting
Sources/LearnGo/       the SwiftUI app
Resources/en/, pt/     the course in each language, with the same ids:
  chapters/              the chapters in Markdown and the index
  exercises/             each exercise: statement, starter code, solution and tests
Tests/GoCoreTests/     core tests and wrong answers for each exercise (WrongAnswers/en and pt)
Icon/                  the layered icon (Icon Composer) and the script that compiles it
```

### Chapter code blocks

A block's opening line says what the app does with it. The tags are the same in both languages:

| Tag | What happens |
| --- | --- |
| ` ```go ` | Compiles and runs, with **Run** |
| ` ```go,compile_fail,erro:<text> ` | Must not compile, and the first error must contain the text |
| ` ```go,should_panic ` | Runs and ends in a panic (or a deadlock) |
| ` ```go,aviso ` | Compiles and runs, and `go vet` must complain |
| ` ```go,ignore ` and ` ```text ` | Only for reading |
| ` ```memoria ` | A drawing of the stack and the heap |

Lines that start with `# ` run but aren't shown. In a ` ```memoria ` block, the Portuguese chapters write `movido` and `liberado`; `moved` and `freed` work too, in either language.

## Inspiration

The content is original, written in English and in Portuguese, with the Go [specification](https://go.dev/ref/spec) and [documentation](https://go.dev/doc/), the [Tour of Go](https://go.dev/tour/), [Effective Go](https://go.dev/doc/effective_go) and projects that teach Go through exercises, such as [golings](https://github.com/mauricioabreu/golings) and [Learn Go with Tests](https://quii.gitbook.io/learn-go-with-tests), as references.

## License

MIT. See [LICENSE](LICENSE).
