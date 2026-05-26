{ config, lib, pkgs, ... }:
{
  environment.packages = with pkgs; [
    neovim
    git
    openssh

    # Some common stuff that people expect to have
    #procps
    #killall
    #diffutils
    #findutils
    #utillinux
    #tzdata
    #hostname
    #man
    #gnugrep
    #gnupg
    #gnused
    #gnutar
    #bzip2
    #gzip
    #xz
    #zip
    #unzip
  ];
  environment.sessionVariables = {
	EDITOR = "nvim";
	VISUAL = "nvim";
  };
 
  user.userName = "cherry";
  time.timeZone = "Asia/Manila";

  #: Set up nix for flakes
  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';

  #: Backup etc files instead of failing to activate generation if a file already exists in /etc
  environment.etcBackupExtension = ".bak";

  #: Read the changelog before changing this value
  system.stateVersion = "24.05";
}
