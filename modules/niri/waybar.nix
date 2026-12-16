{ config, pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 32;
        spacing = 6;

        modules-left = [
          "niri/workspaces"
          "niri/window"
        ];
        modules-center = [ "clock" ];
        modules-right = [
          "tray"
          "pulseaudio"
          "network"
          "battery"
        ];

        "niri/workspaces" = { };

        "niri/window" = {
          format = "{title}";
          max-length = 60;
        };

        clock = {
          format = "{:%a %d %b  %H:%M}";
        };

        tray = {
          spacing = 8;
        };

        pulseaudio = {
          format = "{icon} {volume}%";
          format-muted = "muted";
          format-icons.default = [
            ""
            ""
            ""
          ];
          on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
          scroll-step = 5;
        };

        network = {
          format-wifi = "{essid}";
          format-ethernet = "{ifname}";
          format-disconnected = "offline";
        };

        battery = {
          format = "{capacity}% {icon}";
          format-icons = [
            ""
            ""
            ""
            ""
            ""
          ];
          states = {
            warning = 20;
            critical = 10;
          };
        };
      };
    };

    style = ''
      * {
        font-family: "${config.font}", sans-serif;
        font-size: 13px;
        min-height: 0;
      }

      window#waybar {
        background-color: rgba(40, 40, 40, 0.92);
        color: #ebdbb2;
      }

      #workspaces button {
        padding: 0 6px;
        color: #a89984;
        background: transparent;
        border-bottom: 2px solid transparent;
      }

      #workspaces button.active {
        color: #ebdbb2;
        border-bottom: 2px solid #d65d0e;
      }

      #workspaces button.urgent {
        color: #fb4934;
      }

      #window {
        color: #a89984;
      }

      #clock,
      #tray,
      #pulseaudio,
      #network,
      #battery,
      #window {
        padding: 0 8px;
        color: #ebdbb2;
      }

      #pulseaudio.muted {
        color: #928374;
      }

      #network.disconnected {
        color: #fb4934;
      }

      #battery.warning {
        color: #fabd2f;
      }

      #battery.critical {
        color: #fb4934;
      }
    '';
  };
}
