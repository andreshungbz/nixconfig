{ __findFile, ... }:
{
  pkt.dev-tools = {
    includes = [
      # <pkt/devenv>
      <pkt/docker>
      <pkt/git>
      <pkt/gpg>
      <pkt/keyd>
      <pkt/postgresql>
      <pkt/wireshark>
    ];

    nixos =
      { pkgs, user, ... }:
      {
        users.users.${user.userName}.packages = with pkgs; [
          # cmdline
          cloc
          exiftool
          distrobox
          dnsmasq
          dnsutils
          ffmpeg
          github-cli
          jq
          ookla-speedtest
          powershell
          texliveFull
          tldr
          wakatime-cli
          wget

          # gui
          postman
          rpi-imager
          vscode
          zed-editor

          # game development
          godot
          godot-mono
        ];
      };

    darwin =
      { pkgs, user, ... }:
      {
        users.users.${user.userName}.packages = with pkgs; [
          # cmdline
          cloc
          exiftool
          dnsmasq
          dnsutils
          jq
          ookla-speedtest
          powershell
          texliveFull
          tldr
          tree
          wakatime-cli
          wget
        ];

        homebrew = {
          brews = [
            "gh"
            "telnet"
          ];

          casks = [
            "jetbrains-toolbox"
            "macfuse"
            "netspot"
            "postman"
            "postman-cli"
            "sshfs-mac"
            "utm"
            "visual-studio-code"
            "warp"
            "zed"
          ];

          masApps = {

          };
        };
      };
  };
}
