# modules/home-manager/home.nix
{
  flake.modules.homeManager.myhome =
    { pkgs, inputs, ... }:
    let
      hm = inputs.self.modules.homeManager;
    in
    {

      imports = [
        hm.shell
        hm.git
      ];

      home.username = "mazin";
      home.homeDirectory = "/home/mazin";

      # Import files from the current configuration directory into the Nix store,
      # and create symbolic links pointing to those store files in the Home directory.
      home.file.".config" = {
        source = ./config;
        recursive = true;
      };

      # Packages that should be installed to the user profile.
      home.packages = with pkgs; [
        fastfetch
        yazi # terminal file manager

        # archives
        zip
        xz
        unzip
        p7zip

        # utils
        ripgrep # recursively searches directories for a regex pattern
        jq # A lightweight and flexible command-line JSON processor
        yq-go # yaml processor https://github.com/mikefarah/yq
        eza # A modern replacement for ‘ls’
        fzf # A command-line fuzzy finder

        # networking tools
        mtr # A network diagnostic tool
        iperf3
        dnsutils # `dig` + `nslookup`
        ldns # replacement of `dig`, it provide the command `drill`
        aria2 # A lightweight multi-protocol & multi-source command-line download utility
        socat # replacement of openbsd-netcat
        nmap # A utility for network discovery and security auditing

        # misc
        alacritty
        file
        which
        tree
        gnused
        gnutar
        gawk
        zstd
        gnupg
        steam
        discord
        gimp
        wf-recorder
        slurp

        # nix related
        #
        # it provides the command `nom` works just like `nix`
        # with more details log output
        nix-output-monitor
        nix-index

        btop # replacement of htop/nmon
        iotop # io monitoring
        iftop # network monitoring

        komikku # manga
        zathura # manga

        # system call monitoring
        strace # system call monitoring
        ltrace # library call monitoring
        lsof # list open files

        # system tools
        sysstat
        lm_sensors # for `sensors` command
        ethtool
        pciutils # lspci
        usbutils # lsusb

        # fonts
        atkinson-hyperlegible
        atkinson-hyperlegible-next
        nerd-fonts.iosevka-term

        chafa
        rofi
        swaybg
        waybar
        wl-clipboard
        ncmpcpp
        htop
        mpv
        imv
        alsa-tools
        alsa-utils
        ppsspp
        wtype
        deluge
        scrcpy
        nixd
      ];

      services.mpd = {
        enable = true;
        musicDirectory = "/home/mazin/Music";
        network.startWhenNeeded = true; # systemd feature: only start MPD service upon connection to its socket
      };

      services.mako = {
        enable = true;

        settings = {
          anchor = "top-right";

          font = "Iosevka Term NF 13";

          background-color = "#262626e6";
          text-color = "#e0e0e0";
          border-color = "#525252";

          border-size = 2;
          border-radius = 8;

          padding = 20;
          margin = 20;

          width = 320;
          height = 110;

          default-timeout = 5000;
          max-visible = 5;

          icons = true;
          markup = true;

          layer = "top";

          format = "<b>%s</b>\\n%b";

          # urgency overrides (valid syntax)
          "urgency=low" = {
            text-color = "#a7f0ba";
            border-color = "#a7f0ba";
            default-timeout = 3000;
          };

          "urgency=high" = {
            text-color = "#ffd7d9";
            border-color = "#ffd7d9";
            default-timeout = 0;
          };
        };
      };

      services.hypridle.settings = {
        general = {
          lock_cmd = "hyprlock";
          before_sleep_cmd = "loginctl lock-session";
          after_sleep_cmd = "hyprctl dispatch dpms on";
          ignore_dbus_inhibit = false;
        };

        listener = [
          {
            timeout = 300; # 5 min
            on-timeout = "hyprlock";
          }
          {
            timeout = 600; # 10 min
            on-timeout = "hyprctl dispatch dpms off";
            on-resume = "hyprctl dispatch dpms on";
          }
        ];
      };

      # wayland.windowManager.hyprland.enable = true;

      # This value determines the home Manager release that your
      # configuration is compatible with. This helps avoid breakage
      # when a new home Manager release introduces backwards
      # incompatible changes.
      #
      # You can update home Manager without changing this value. See
      # the home Manager release notes for a list of state version
      # changes in each release.
      home.stateVersion = "26.05";
    };
}
