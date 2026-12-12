import AppKit
import SwiftUI
import GoCore

/// As Boas-vindas: por onde continuar, o mapa dos capítulos e o estado do compilador.
struct WelcomeView: View {
    @Environment(AppModel.self) private var app

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Learn Go").font(Theme.display()).tracking(-0.4).foregroundStyle(Theme.text)
                    Text("Go com o compilador ao lado: cada exemplo roda, cada exercício é corrigido pelo go test")
                        .font(.title3)
                        .foregroundStyle(Theme.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                if app.toolchainState.isMissing {
                    ToolchainMissing(compact: true)
                        .card()
                }
                continueCard
                VStack(alignment: .leading, spacing: 10) {
                    Text("Capítulos").font(.title3.bold()).foregroundStyle(Theme.text)
                    Grid(horizontalSpacing: 12, verticalSpacing: 12) {
                        ForEach(rows, id: \.first?.id) { row in
                            GridRow {
                                ForEach(row) { chapter in ChapterCard(chapter: chapter) }
                                if row.count == 1 { Color.clear.gridCellUnsizedAxes([.horizontal, .vertical]) }
                            }
                        }
                    }
                }
                ShortcutCard(symbol: "square.and.pencil", title: "Rascunho",
                             text: "Um main.go só seu para testar ideias, rodar exemplos e ler os erros do compilador com calma.") {
                    app.route = .playground
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
            .frame(maxWidth: 1000, alignment: .leading)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .scrollEdgeEffectStyle(.soft, for: .top)
    }

    /// Dois capítulos por linha, numa `Grid`: só ela dá a altura da linha aos dois cartões.
    private var rows: [[Chapter]] {
        stride(from: 0, to: app.course.chapters.count, by: 2).map {
            Array(app.course.chapters[$0..<min($0 + 2, app.course.chapters.count)])
        }
    }

    @ViewBuilder private var continueCard: some View {
        let unread = app.course.chapters.first { !app.progress.isRead($0.id) }
        if let next = app.nextExercise {
            let saved = app.progress.progress(next.id)
            let chapter = app.course.chapter(id: next.chapter)
            // Quem ainda não leu o capítulo do próximo exercício começa pela leitura.
            if let chapter, !app.progress.isRead(chapter.id), saved.code == nil {
                ShortcutCard(symbol: "book.fill", title: "Começar: \(chapter.title)",
                             text: chapter.summary, prominent: true) { app.route = .chapter(chapter.id) }
            } else {
                ShortcutCard(
                    symbol: "arrow.right.circle.fill",
                    title: "Continuar: \(next.title)",
                    text: saved.total > 0 && !saved.solved
                        ? "\(saved.passed) de \(saved.total) testes passando. \(next.concept)."
                        : "\(next.kind.label): \(next.concept).",
                    prominent: true
                ) { app.route = .exercise(next.id) }
            }
        } else if let unread {
            ShortcutCard(symbol: "book.fill", title: "Ler: \(unread.title)", text: unread.summary, prominent: true) {
                app.route = .chapter(unread.id)
            }
        } else {
            ShortcutCard(symbol: "checkmark.seal.fill", title: "Tudo resolvido",
                         text: "Os \(app.course.exercises.count) exercícios passaram em todos os testes.", prominent: true) {
                app.route = .playground
            }
        }
    }
}

/// Um capítulo no mapa: número, título, se foi lido e um ponto por exercício.
private struct ChapterCard: View {
    @Environment(AppModel.self) private var app
    let chapter: Chapter

    var body: some View {
        Button { app.route = .chapter(chapter.id) } label: {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .firstTextBaseline) {
                    LabelText("Capítulo \(chapter.number)", color: Theme.link)
                    Spacer()
                    if app.progress.isRead(chapter.id) {
                        Image(systemName: "book.closed.fill").foregroundStyle(Theme.pass).accessibilityLabel("lido")
                    }
                }
                Text(chapter.title).font(.title3.weight(.semibold)).foregroundStyle(Theme.text)
                Text(chapter.summary)
                    .font(.callout)
                    .foregroundStyle(Theme.secondary)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                HStack(spacing: 5) {
                    ForEach(chapter.exercises) { exercise in
                        Circle()
                            .fill(app.progress.progress(exercise.id).solved ? Theme.pass : Theme.hairline)
                            .frame(width: 8, height: 8)
                            .help(exercise.title)
                    }
                    Text("\(app.solvedCount(in: chapter)) de \(chapter.exercises.count) exercícios")
                        .font(.subheadline)
                        .foregroundStyle(Theme.secondary)
                        .monospacedDigit()
                        .padding(.leading, 4)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
            .card()
            .contentShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
    }
}

/// Um cartão que leva a uma tela.
struct ShortcutCard: View {
    let symbol: String
    let title: String
    let text: String
    var prominent = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(alignment: .top, spacing: 14) {
                Image(systemName: symbol)
                    .font(.title2)
                    .foregroundStyle(prominent ? Theme.brand : Theme.link)
                    .frame(width: 28)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 4) {
                    Text(title).font(.title3.weight(.semibold)).foregroundStyle(Theme.text)
                    Text(text)
                        .font(.callout)
                        .foregroundStyle(Theme.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Spacer(minLength: 0)
                Image(systemName: "chevron.right").font(.callout.weight(.semibold)).foregroundStyle(Theme.tertiary)
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .card(fill: prominent ? Theme.brand.opacity(0.1) : Theme.fill)
            .contentShape(RoundedRectangle(cornerRadius: Theme.cardRadius))
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
    }
}

/// O painel das Boas-vindas: o compilador, o progresso e como o app funciona.
struct WelcomeInspector: View {
    @Environment(AppModel.self) private var app

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("O compilador").font(Theme.panelTitle)
                ToolchainStatus()
                VStack(alignment: .leading, spacing: 8) {
                    LabelText("Seu progresso")
                    progressRow("Capítulos lidos", app.course.chapters.filter { app.progress.isRead($0.id) }.count, app.course.chapters.count)
                    progressRow("Exercícios resolvidos", app.solvedCount, app.course.exercises.count)
                }
                VStack(alignment: .leading, spacing: 8) {
                    LabelText("Como funciona")
                    MarkdownText(text: """
                    - Os capítulos explicam com exemplos que rodam na hora.
                    - Cada exercício é um arquivo `.go`: conserte o que não compila, ou escreva o que falta, até o `go test` passar.
                    - Os erros do compilador, do `go vet` e os pânicos mais comuns vêm com uma explicação em português.
                    - Tudo roda no Go da sua máquina, sem internet.
                    """, size: 13)
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .scrollEdgeEffectStyle(.soft, for: .top)
    }

    private func progressRow(_ title: String, _ done: Int, _ total: Int) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text(title).foregroundStyle(Theme.prose)
                Spacer()
                Text("\(done) de \(total)").foregroundStyle(Theme.secondary).monospacedDigit()
            }
            .font(.callout)
            ProgressView(value: Double(done), total: Double(max(total, 1)))
                .tint(Theme.pass)
                .accessibilityLabel(title)
                .accessibilityValue("\(done) de \(total)")
        }
    }
}

/// O `go` encontrado, ou a procura por ele.
struct ToolchainStatus: View {
    @Environment(AppModel.self) private var app

    var body: some View {
        switch app.toolchainState {
        case .searching:
            HStack(spacing: 8) {
                ProgressView().controlSize(.small)
                Text("Procurando o go…").foregroundStyle(Theme.secondary)
            }
        case .found(let toolchain):
            VStack(alignment: .leading, spacing: 6) {
                Label("Go \(toolchain.shortVersion)", systemImage: "checkmark.circle.fill")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(Theme.pass)
                Text(Self.home(toolchain.go.path))
                    .font(.callout.monospaced())
                    .foregroundStyle(Theme.secondary)
                    .textSelection(.enabled)
                Text("Os módulos do app declaram go \(Toolchain.languageVersion), sem cgo e sem internet.")
                    .font(.callout)
                    .foregroundStyle(Theme.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        case .missing(let outdated):
            VStack(alignment: .leading, spacing: 6) {
                Label(outdated.map { "Go \($0.shortVersion) é velho demais" } ?? "go não encontrado",
                      systemImage: "exclamationmark.triangle.fill")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(Theme.warn)
                Text(outdated.map { "Encontrei \(Self.home($0.go.path)), mas o app precisa do Go \(Toolchain.languageVersion) ou mais novo." }
                     ?? "Procurei em \(Toolchain.candidates().map { Self.home($0.deletingLastPathComponent().path) }.joined(separator: ", ")).")
                    .font(.callout)
                    .foregroundStyle(Theme.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    static func home(_ path: String) -> String { path.replacingOccurrences(of: NSHomeDirectory(), with: "~") }
}

/// Sem `go` não há o que compilar: como instalar, e um botão para procurar de novo.
struct ToolchainMissing: View {
    @Environment(AppModel.self) private var app
    var compact = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(outdated == nil ? "O Go não está instalado" : "O Go instalado é velho demais",
                  systemImage: "exclamationmark.triangle.fill")
                .font(.body.weight(.semibold))
                .foregroundStyle(Theme.warn)
            Text(explanation)
                .font(.callout)
                .foregroundStyle(Theme.secondary)
                .fixedSize(horizontal: false, vertical: true)
            Text(Toolchain.installCommand)
                .font(.callout.monospaced())
                .foregroundStyle(Theme.text)
                .textSelection(.enabled)
                .padding(8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.inlineCode, in: RoundedRectangle(cornerRadius: Theme.rowRadius, style: .continuous))
            HStack(spacing: 10) {
                Button {
                    NSPasteboard.general.clearContents()
                    NSPasteboard.general.setString(Toolchain.installCommand, forType: .string)
                } label: { Label("Copiar o comando", systemImage: "doc.on.doc") }
                Link(destination: Toolchain.downloadPage) { Label("Instalador oficial", systemImage: "arrow.down.circle") }
                Button { Task { await app.findToolchain() } } label: {
                    Label("Procurar de novo", systemImage: "arrow.clockwise")
                }
                .help("Depois de instalar, procura o go outra vez sem reabrir o app")
            }
            .controlSize(compact ? .small : .regular)
        }
        .padding(compact ? 12 : 20)
        .frame(maxWidth: compact ? .infinity : 560, alignment: .leading)
        .frame(maxWidth: .infinity, maxHeight: compact ? nil : .infinity)
    }

    private var outdated: Toolchain? {
        if case .missing(let old) = app.toolchainState { old } else { nil }
    }

    private var explanation: String {
        if let outdated {
            return "Os exemplos e os exercícios declaram go \(Toolchain.languageVersion) no go.mod, e o Go \(outdated.shortVersion) recusa o módulo. Atualize pelo Homebrew, ou baixe o instalador oficial em go.dev/dl, que põe o Go em /usr/local/go."
        }
        return "Os exemplos e os exercícios usam o go da sua máquina. Instale com o Homebrew, no Terminal, ou com o instalador oficial de go.dev/dl, que põe o Go em /usr/local/go."
    }
}
