# nixdots/fonts/determination/default.nix
{ pkgs }:
pkgs.stdenv.mkDerivation {
  pname = "determination-font";
  version = "1.0";
  src = ./.;
  installPhase = ''
    runHook preInstall
    find . -name "*.ttf" -exec install -Dm644 {} -t $out/share/fonts/truetype \;
    find . -name "*.otf" -exec install -Dm644 {} -t $out/share/fonts/opentype \;
    runHook postInstall
  '';
}
