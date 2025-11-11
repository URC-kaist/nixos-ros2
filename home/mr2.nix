{ config, pkgs, ... }:

{
  home.username = "mr2";
  home.homeDirectory = "/home/mr2";
  home.stateVersion = "24.05";

  home.packages = with pkgs; [
    git
    htop
    gh
    lazygit
    nodejs
    btop
    bat
    codex
  ];

  programs.git = {
    enable = true;
    userName = "Gyungmin Myung";
    userEmail = "gmmyung@kaist.ac.kr";
  };
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
  };

  xdg.configFile."nvim" = {
    source = ./nvim;
    recursive = true;
  };

  home.file.".bashrc".text = ''
    export EDITOR=nvim
  '';
}
