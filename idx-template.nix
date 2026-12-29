{ pkgs, ... }: {
  packages = [];
  bootstrap = ''
    mkdir "$out"
    mkdir -p "$out/.idx/"
    cp -rf ${./dev.nix} "$out/.idx/dev.nix"
    echo "# Research PoC marker template" > "$out/README.md"
    echo "Writes a timestamp marker to \$HOME/poc_marker.txt on workspace create." >> "$out/README.md"
    chmod -R +w "$out"
  '';
}
