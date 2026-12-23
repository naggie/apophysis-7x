# Upstream's prebuilt 7X.15D release run under wine. Building from src/ needs
# Delphi XE2 and the proprietary TMS Scripter Studio, neither of which exist on
# Linux, so there is no source build and no dev shell.
{
  lib,
  stdenvNoCC,
  fetchurl,
  unzip,
  imagemagick,
  makeDesktopItem,
  copyDesktopItems,
  wineWow64Packages,
}:
let
  wine = wineWow64Packages.stable;
in
stdenvNoCC.mkDerivation {
  pname = "apophysis-7x";
  version = "7x.15d";

  src = fetchurl {
    url = "https://codeberg.org/xyrus02/apophysis-7x/releases/download/releases%2F7x15d/7x.15d.zip";
    hash = "sha256-c3ujbHHcD1XKIH4eoyZwz1xDfPdtgTt42Jxi6M8PCfU=";
  };

  sourceRoot = ".";

  nativeBuildInputs = [
    unzip
    imagemagick
    copyDesktopItems
  ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/share/apophysis-7x $out/bin
    cp -r . $out/share/apophysis-7x

    # The app runs from the read-only store fine: it keeps settings in the
    # registry and writes its own files to %APPDATA%. A per-user prefix keeps
    # it away from other wine programs. The overrides skip wineboot's mono and
    # gecko install prompts, which the Delphi app has no use for.
    cat > $out/bin/apophysis-7x <<EOF
    #!/bin/sh
    export WINEPREFIX="\''${XDG_DATA_HOME:-\$HOME/.local/share}/apophysis-7x/wine"
    mkdir -p "\$WINEPREFIX"
    export WINEDLLOVERRIDES="mscoree,mshtml="
    export WINEDEBUG=-all
    exec ${wine}/bin/wine $out/share/apophysis-7x/Apophysis7X64.exe "\$@"
    EOF
    chmod +x $out/bin/apophysis-7x

    mkdir -p $out/share/icons/hicolor/256x256/apps
    # icotool fails on this .ico: later entries have bad bitmap sizes
    magick "Resources/vista7-main.ico[0]" $out/share/icons/hicolor/256x256/apps/apophysis-7x.png

    runHook postInstall
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "apophysis-7x";
      desktopName = "Apophysis 7X";
      comment = "Fractal flame editor";
      exec = "apophysis-7x";
      icon = "apophysis-7x";
      categories = [ "Graphics" ];
    })
  ];

  meta = {
    description = "Fractal flame editor and renderer, run under wine";
    homepage = "https://codeberg.org/xyrus02/apophysis-7x";
    license = lib.licenses.gpl2Plus;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "apophysis-7x";
  };
}
