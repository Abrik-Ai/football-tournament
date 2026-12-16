#!/usr/bin/env bash
# Build helper for Linux and macOS (Windows: use build.bat).
#
#   ./build.sh setup   Download JavaFX for YOUR system into lib/javafx/
#                      (run once after cloning; then open the project in any editor)
#   ./build.sh jar     Build dist/FootballTournament.jar with JavaFX for
#                      Windows, Linux and macOS inside, plus data/ and run scripts
#
# Only uses JDK tools (javac, jar) and curl. No Maven, no extra libraries.

set -euo pipefail
cd "$(dirname "$0")"

FX_VERSION="21.0.5"
FX_MODULES="base graphics controls"
FX_PLATFORMS="win linux mac-aarch64"
MAVEN="https://repo1.maven.org/maven2/org/openjfx"
JAR_NAME="FootballTournament.jar"
MAIN_CLASS="view.Launcher"

fetch() {  # module platform destination
  local url="$MAVEN/javafx-$1/$FX_VERSION/javafx-$1-$FX_VERSION-$2.jar"
  if [ ! -f "$3" ]; then
    echo "  downloading javafx-$1 ($2)"
    curl -fsSL -o "$3.part" "$url"
    mv "$3.part" "$3"
  fi
}

my_platform() {
  case "$(uname -s)" in
    Linux)  echo "linux" ;;
    Darwin) if [ "$(uname -m)" = "arm64" ]; then echo "mac-aarch64"; else echo "mac"; fi ;;
    *)      echo "win" ;;
  esac
}

setup() {
  echo "==> JavaFX $FX_VERSION for $(my_platform) -> lib/javafx/"
  mkdir -p lib/javafx
  for m in $FX_MODULES; do
    fetch "$m" "$(my_platform)" "lib/javafx/javafx-$m.jar"
  done
}

build_jar() {
  setup

  echo "==> JavaFX for all platforms -> build/fx/"
  mkdir -p build/fx
  for p in $FX_PLATFORMS; do
    for m in $FX_MODULES; do
      fetch "$m" "$p" "build/fx/javafx-$m-$p.jar"
    done
  done

  echo "==> Compiling"
  rm -rf build/classes dist
  mkdir -p build/classes dist
  find src -name '*.java' > build/sources.txt
  javac --release 21 -encoding UTF-8 -cp "lib/javafx/*" -d build/classes @build/sources.txt

  # copy non-Java files from src/ (e.g. CSS) next to the classes
  (cd src && find . -type f ! -name '*.java') > build/resources.txt
  if [ -s build/resources.txt ]; then
    (cd src && tar cf - -T ../build/resources.txt) | (cd build/classes && tar xf -)
  fi

  echo "==> Adding JavaFX (Windows, Linux, macOS) into the jar"
  (
    cd build/classes
    for j in ../fx/*.jar; do jar xf "$j"; done
    rm -f module-info.class META-INF/MANIFEST.MF META-INF/*.SF META-INF/*.RSA META-INF/*.DSA
  )

  echo "==> Packing dist/$JAR_NAME"
  jar --create --file "dist/$JAR_NAME" --main-class "$MAIN_CLASS" -C build/classes .

  # sample data next to the jar (the app reads ./data/*.csv)
  mkdir -p dist/data
  find data -type f ! -name '.gitkeep' -exec cp {} dist/data/ \;

  printf '@echo off\r\ncd /d "%%~dp0"\r\njava -jar %s\r\npause\r\n' "$JAR_NAME" > dist/run.bat
  printf '#!/usr/bin/env bash\ncd "$(dirname "$0")"\njava -jar %s\n' "$JAR_NAME" > dist/run.sh
  chmod +x dist/run.sh

  echo
  echo "Done: dist/ contains $JAR_NAME, data/, run.bat, run.sh"
  echo "Test it: ./dist/run.sh"
}

case "${1:-}" in
  setup) setup; echo "Done. Open the project in any editor and run view.Launcher." ;;
  jar)   build_jar ;;
  *)     echo "Usage: ./build.sh setup | ./build.sh jar"; exit 1 ;;
esac
