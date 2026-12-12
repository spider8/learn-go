#!/bin/bash
# Compila o Learn Go e monta "build/Learn Go.app".
#   ./build.sh          compila (release)
#   ./build.sh debug    compila em modo debug
#   ./build.sh run      compila, fecha a instância anterior e abre a nova
#   ./build.sh run -route playground   abre direto numa tela (welcome, playground,
#                                      chapter:<id>, exercise:<id>)
#   ./build.sh run -appearance light   uma aparência (light, dark, light-hc, dark-hc)
#   ./build.sh run -lang en            abre em inglês (en) ou português (pt) só nesta execução,
#                                      sem mudar o idioma escolhido no menu
#   ./build.sh run -window 1160x680    a janela num tamanho (nunca abaixo do mínimo)
#   ./build.sh run -route exercise:ola -test solution
#                                      roda os testes com a solução (ou starter, ou um arquivo .go)
#                                      sem gravar no progresso; no rascunho, executa o código
#   ./build.sh run -toolchain missing  finge que o Go não está instalado (old: que é velho demais)
set -euo pipefail
cd "$(dirname "$0")"

CONFIG=release
[ "${1:-}" = "debug" ] && CONFIG=debug

echo "Compilando ($CONFIG)..."
swift build -c "$CONFIG" --product LearnGo
BIN=$(swift build -c "$CONFIG" --show-bin-path)/LearnGo

APP="build/Learn Go.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp Info.plist "$APP/Contents/Info.plist"
cp "$BIN" "$APP/Contents/MacOS/LearnGo"
cp -R Resources/. "$APP/Contents/Resources/"
# O ícone em camadas do Icon Composer vira Assets.car (com o vidro do macOS 26) e um .icns de reserva.
Icon/compile.sh
cp Icon/out/Assets.car Icon/out/AppIcon.icns "$APP/Contents/Resources/"

codesign --force --sign - "$APP" >/dev/null
# Sem isso o Finder e o Dock podem continuar com o ícone guardado da build anterior.
/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister -f "$APP"
echo "Pronto: $APP"

if [ "${1:-}" = "run" ]; then
  pkill -x LearnGo 2>/dev/null || true
  for _ in 1 2 3 4 5 6 7 8 9 10; do
    pgrep -x LearnGo >/dev/null || break
    sleep 0.2
  done
  # O LaunchServices leva cerca de 1 s para soltar o app fechado; antes disso o open dá -600.
  for attempt in 1 2 3 4; do
    open "$APP" --args "${@:2}" 2>/dev/null && break
    if [ "$attempt" = 4 ]; then
      echo "Não consegui abrir $APP. Tente: open $APP" >&2
      exit 1
    fi
    sleep 1
  done
fi
