{
  inputs,
  config,
  pkgs,
  ...
}: {
  imports = [
    inputs.spicetify-nix.homeManagerModules.default
    inputs.sops-nix.homeManagerModules.sops
    ../common.nix
    inputs.self.homeManagerModules.aria2
    # inputs.self.homeManagerModules.pi
    inputs.self.homeManagerModules.firefox
    inputs.self.homeManagerModules.zen
    inputs.self.homeManagerModules.alacritty
    inputs.self.homeManagerModules.zellij
    inputs.self.homeManagerModules.spicetify
    inputs.self.homeManagerModules.mpv
    inputs.self.homeManagerModules.rescrobbled
    inputs.self.homeManagerModules.trakt-scrobbler
    # inputs.self.homeManagerModules.niri
    # inputs.self.homeManagerModules.noctalia
    inputs.self.homeManagerModules.zathura
    inputs.self.homeManagerModules.yazi
    inputs.self.homeManagerModules.zed
    inputs.self.homeManagerModules.wezterm
    # ../pi.nix
  ];

  sops.age = {
    keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    sshKeyPaths = [];
  };

  home.packages = with pkgs; [
    alacritty
    kairos-desktop
    unstable.t3code
    python3
    prismlauncher-offline
    unstable.sgdboop
    thunderbird
    gh
    unstable.codex
    unstable.chatgpt
    unstable.mistral-vibe
    unstable.pi-coding-agent
    inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.helium
    qbittorrent
    cider
    obsidian
    vscode
    koreader
    drawy
  ];

  xdg.dataFile."applications/org.kairos.Kairos.desktop".source = "${pkgs.kairos-desktop}/share/applications/org.kairos.Kairos.desktop";

  # WARP's tray app has its own login autostart, separate from the system daemon.
  xdg.configFile."autostart/com.cloudflare.WarpTaskbar.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Cloudflare Zero Trust
    Hidden=true
  '';

  programs.git = {
    lfs.enable = true;
    settings.push.autoSetupRemote = true;
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      "*" = {
        IdentityAgent = "~/.1password/agent.sock";
      };
    };
  };
}
