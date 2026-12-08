{ pkgs, config, ... }:
{
  home.packages = with pkgs; [
    _1password-gui
    cliphist
    darktable
    # shortcut: remove once the locked nixpkgs includes NixOS/nixpkgs#596428.
    (discord.override {
      unwrappedDiscord = discord.unwrappedDiscord.overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [ jq ];
        postInstall = (old.postInstall or "") + ''
          app="$out/opt/Discord"
          jq --arg root "$app/modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
            "$app/resources/build_info.json" > build_info.json
          install -m444 build_info.json "$app/resources/build_info.json"
        '';
      });
    })
    dropbox-cli
    dconf
    filezilla
    gimp
    handbrake
    pavucontrol
    playerctl
    plexamp
    plex-desktop
    proton-vpn
    proton-authenticator
    protonmail-desktop
    signal-desktop
    slack
    spotify
    spotifyd
    standardnotes
    tailscale
    vlc
    zoom-us
    lmstudio
    feh
    jetbrains-toolbox
    libsForQt5.qt5ct
    kdePackages.qt6ct
  ];

  programs.google-chrome = {
    enable = true;
    package = pkgs.google-chrome;
  };
}
