{ config, ... }:
let
  home = config.home.homeDirectory;
  log = "${home}/Library/Logs/rex-group-sessions.log";
  orcaBots = "${home}/.orca/bots";
  orcaBotsLog = "${home}/Library/Logs/check-orca-bots.log";
in
{
  home.file.".local/bin/rex".source =
    config.lib.file.mkOutOfStoreSymlink "/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";

  launchd.agents.rex-group-sessions = {
    enable = true;
    config = {
      ProgramArguments = [
        "${home}/.local/bin/rex"
        "do"
        "${config.xdg.configHome}/rex/group_sessions_watch.lua"
        "--all"
        "--autostart=false"
      ];
      KeepAlive = true;
      RunAtLoad = true;
      # rex do exits 4 when the server is not running yet or goes away; retry every 10 s.
      ThrottleInterval = 10;
      StandardOutPath = log;
      StandardErrorPath = log;
    };
  };

  # Any change under the bots directory, including a SOUL.md edit, starts the check.
  launchd.agents.check-orca-bots = {
    enable = true;
    config = {
      ProgramArguments = [
        "${config.xdg.configHome}/rex/bin/watch-orca-bots"
        orcaBots
      ];
      WatchPaths = [ orcaBots ];
      RunAtLoad = true;
      StandardOutPath = orcaBotsLog;
      StandardErrorPath = orcaBotsLog;
    };
  };
}
