{ __findFile, inputs, ... }:
{
  pkt.desktop-apps = {
    includes = [
      <pkt/bitwarden>
      <pkt/davinci-resolve>
      <pkt/flatpak>
      <pkt/headsetcontrol>
      <pkt/kitty>
      <pkt/openrazer>
      <pkt/proton>
      <pkt/sunshine>
      <pkt/tailscale>
    ];

    nixos =
      { pkgs, user, ... }:
      {
        imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

        services.flatpak.packages = [
          "app.fluxer.Fluxer"
        ];

        users.users.${user.userName}.packages = with pkgs; [
          # https://apps.gnome.org/
          baobab
          eyedropper
          gnome-calculator
          gnome-characters
          gnome-disk-utility
          gnome-font-viewer
          gnome-logs
          gnome-text-editor
          impression
          loupe
          papers

          # anki
          # brave
          discord
          discord-canary
          discord-ptb
          cider-2
          firefox
          hardinfo2
          libreoffice
          localsend
          microsoft-edge
          moonfin
          obsidian
          obs-studio
          # onlyoffice-desktopeditors # https://github.com/NixOS/nixpkgs/issues/410814
          qbittorrent
          signal-desktop
          telegram-desktop
          thunderbird
          veracrypt
          vesktop
          vlc
          zapfast
          zoom-us
        ];
      };

    darwin = {
      homebrew = {
        casks = [
          "anki"
          "brave-browser"
          "discord"
          "firefox"
          "google-drive"
          "helium-browser"
          "iina"
          "microsoft-edge"
          "moonfin"
          "obs"
          "obsidian"
          "qbittorrent"
          "signal"
          "ti-connect-ce"
          "veracrypt"
          "vorssaint"
          "zoom"
        ];

        masApps = {
          # "Affinity Designer 2" = 1616831348;
          # "Affinity Photo 2: Image Editor" = 1616822987;
          # "Affinity Publisher 2" = 1606941598;
          "Goodnotes 6: AI Notes & Docs" = 1444383602;
          "LocalSend" = 1661733229;
          "Pixelmator Pro" = 1289583905;
          "Telegram" = 747648890;
          "WhatsApp Messenger" = 310633997;
        };
      };
    };
  };
}
