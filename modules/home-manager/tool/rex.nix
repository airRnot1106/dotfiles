{ config, ... }:
{
  home.file.".local/bin/rex".source =
    config.lib.file.mkOutOfStoreSymlink "/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";
}
