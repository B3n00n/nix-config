_:
{
  programs.zsh = {
    enable                    = true;
    autosuggestion.enable     = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      gs = "git status";
      gl = "git log --oneline --graph --decorate";
    };

    oh-my-zsh = {
      enable  = true;
      plugins = [ "git" "sudo" ];
    };

    initContent = ''
      PROMPT='%F{cyan}%~%f %(?:%F{green}➜:%F{red}➜)%f '
    '';
  };
}
