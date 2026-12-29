{ pkgs, ... }: {
  channel = "stable-24.05";
  packages = [];
  env = {};
  idx = {
    extensions = [];
    workspace = {
      onCreate = {
        poc-marker = "echo \"onCreate-marker-$(date +%s)-$(whoami)\" > $HOME/poc_marker.txt";
        default.openFiles = [ "README.md" "poc_marker.txt" ];
      };
    };
    previews = {
      enable = false;
    };
  };
}
