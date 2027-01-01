{ config, pkgs, ... }@inputs:
{
  programs.obs-studio = {
    enable = inputs.lib.mkDefault false;
    enableVirtualCamera = config.programs.obs-studio.enable;
    plugins = with pkgs.obs-studio-plugins; [
      obs-source-clone
      wlrobs
    ];
  };
}
