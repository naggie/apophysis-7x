# Apophysis 7X
Apophysis was written with Delphi 5.0 and is now developed using Delphi XE2

The rendering engine (with some modifications) comes from a screensaver by Ronald Hordijk: http://home.kabelfoon.nl/~rhordijk/progs.html#flame
The original flame code was written by Scott Draves: http://flam3.com/index.cgi?&menu=code

## Third party libraries
To compile you'll need a few third-party controls and libraries:

### Scripter Studio
http://www.tmssoftware.com/scriptstudio.htm

### XML Parser
http://www.destructor.de/

### Indy Internet Components
http://www.indyproject.org/

### Portable Network Graphics Delphi
http://pngdelphi.sourceforge.net/

## Nix

Fork of https://codeberg.org/xyrus02/apophysis-7x. `flake.nix` packages upstream's prebuilt 7X.15D release (64-bit) to run under wine, since the source needs Delphi XE2 and TMS Scripter Studio, which don't run on Linux.

```bash
nix run github:naggie/apophysis-7x
```

The wine prefix lives in `$XDG_DATA_HOME/apophysis-7x/wine` (default `~/.local/share/apophysis-7x/wine`).
