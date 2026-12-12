# Written by `dartvel build linux --format nix`; rebuilt with every release.
{ autoPatchelfHook, fetchurl, lib, stdenv }:

let
  sources = builtins.fromJSON (builtins.readFile ./sources.json);
  system = stdenv.hostPlatform.system;
  source = sources.systems.${system} or (throw "dartvel is not built for ${system}");
in
stdenv.mkDerivation {
  pname = "dartvel";
  version = sources.version;

  src =
    if source ? url then
      fetchurl {
        url = source.url;
        hash = source.hash;
      }
    else
      ./. + "/${source.file}";

  sourceRoot = ".";
  nativeBuildInputs = [ autoPatchelfHook ];
  buildInputs = [ stdenv.cc.cc.lib ];
  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    cp -a --no-preserve=ownership usr/. "$out/"
    mkdir -p "$out/lib/dartvel"
    tail -n +15 usr/bin/dartvel | tar -xzf - -C "$out/lib/dartvel"
    rm -f "$out/bin/dartvel"
    ln -s "$out/lib/dartvel/bin/dartvel" "$out/bin/dartvel"
    runHook postInstall
  '';

  meta = {
    description = "Dartvel command line";
    longDescription = "Dartvel is a batteries-included, AI-native full-stack application platform built around Flutter. This package is its command line: create, build, run and deploy Dartvel apps.\n\nRunning the command does not need Flutter or Dart. Building an app does need Flutter, for whichever target you build; Dartvel installs the toolchains it needs under ~/.dartvel when you ask it to.";
    homepage = "https://dartvel.dev";
    license = {
      shortName = "FSL-1.1-MIT";
      fullName = "Functional Source License, Version 1.1, MIT Future License";
      url = "https://fsl.software";
      free = false;
    };
    mainProgram = "dartvel";
    platforms = [ "aarch64-linux" "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
