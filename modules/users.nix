{ pkgs, vars, ... }:
{
  users.users.${vars.user.username} = {
    isNormalUser = true;
    shell        = pkgs.zsh;
    extraGroups  = [ "wheel" "networkmanager" "dialout" "docker" ];
  };

  programs.zsh.enable = true;
}
