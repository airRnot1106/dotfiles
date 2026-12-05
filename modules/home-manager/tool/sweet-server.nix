{
  inputs,
  pkgs,
  config,
  ...
}:
let
  sweet-ime = inputs.nur-packages.packages.${pkgs.stdenv.hostPlatform.system}.sweet-ime;
  log = "${config.home.homeDirectory}/Library/Logs/sweet-server.log";
in
{
  launchd.agents.sweet-server = {
    enable = true;
    config = {
      ProgramArguments = [
        "${sweet-ime}/bin/sweet-server"
        "--listen"
        "127.0.0.1:47302"
      ];
      KeepAlive = true;
      RunAtLoad = true;
      # A key waits for the answer, so the server is not run as a background job.
      ProcessType = "Interactive";
      StandardOutPath = log;
      StandardErrorPath = log;
    };
  };
}
