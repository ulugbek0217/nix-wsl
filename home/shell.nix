{ pkgs, ... }:

{
  home.packages = with pkgs; [
    bash-completion
    bashInteractive
    bash-preexec
  ];

  programs.bash = {
    enable = true;

    enableCompletion = true;

    shellAliases = {
      ll = "eza -lah";
      la = "eza -a";
      ls = "eza";
      cat = "bat";
    };

    historyControl = [ "ignoredups" "erasedups" ];
    historySize = 100000;
    historyFileSize = 100000;

    initExtra = ''
      eval "$(starship init bash)"
    '';
  };

  programs.starship = {
    enable = true;
    enableBashIntegration = true;

    settings = {
      palette = "catppuccin";

       palettes.catppuccin = {
         blue = "#89b4fa";
         green = "#a6e3a1";
         yellow = "#f9e2af";
         red = "#f38ba8";
         text = "#cdd6f4";
         surface = "#313244";
       };

       directory.style = "fg:blue";
       git_branch.style = "fg:green";
       character.success_symbol = "[❯](fg:red)";
    };
  };

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };
}
