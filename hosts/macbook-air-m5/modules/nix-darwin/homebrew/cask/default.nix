{ modules, ... }:
{
  imports = [
    modules.nix-darwin.homebrew.cask."1password"
    modules.nix-darwin.homebrew.cask."t3-code@nightly"
  ]
  ++ (with modules.nix-darwin.homebrew.cask; [
    ghostty
    google-chrome
    kanaemi
    keepingyouawake
    keyboardcleantool
    maccy
    nani
    orca
    phi
    rex-app
    steam
    symboliclinker
    thaw
    tinycast
    wakatime
    zoom
  ]);
}
