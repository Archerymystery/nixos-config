# Noctalia settings, mirrored from the GUI by the dmopp/settings-to-nix plugin
# (/home/archer/.local/state/noctalia/settings.toml). Every export overwrites this file.
#
# This file is your backup: keep it somewhere safe, for example in git.
#
# To restore, run this as your user in the directory of this file:
#   $(nix-build --no-out-link ./_noctalia-settings.nix)/bin/noctalia-restore-settings
# It replaces settings.toml (the old one is kept as settings.toml.bak-<time>).
# Then restart Noctalia; it installs the plugins listed here again on startup.
{ pkgs ? import <nixpkgs> { } }:
let
  settings = {
    bar.default = {
      capsule_group = [
        {
          accordion = false;
          accordion_direction = "end";
          border_width = 1.0;
          enabled = true;
          fill = "surface_container";
          id = "g1";
          members = [ "widget_2" "widget" ];
          opacity = 1.0;
          padding = 6.0;
        }
      ];
      center = [ "clock" "brightness" ];
      end = [
        "group:g1"
        "media"
        "tray"
        "notifications"
        "clipboard"
        "network"
        "bluetooth"
        "volume"
        "battery"
        "bar_2"
        "session"
      ];
      margin_ends = 0;
      start = [
        "workspaces"
        "ram"
        "updates"
        "status"
        "audio_visualizer"
        "toggle"
        "bar"
        "keyboard_layout"
        "bar_3"
        "summary"
      ];
    };
    battery.device."/org/freedesktop/UPower/devices/headset_dev_A4_40_3D_A9_44_CB".warning_threshold = 10;
    bluetooth = {
      connect_when_enabled = true;
      connection_notifications = true;
    };
    calendar = {
      dedupe_events = true;
      enabled = true;
    };
    config_version = 20;
    control_center.calendar.show_events_location = true;
    desktop_widgets = {
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = { };
      widget_order = [ ];
    };
    location.auto_locate = true;
    lockscreen_widgets = {
      enabled = true;
      grid = {
        cell_size = 16;
        major_interval = 4;
        visible = true;
      };
      schema_version = 2;
      widget = {
        "lockscreen-login-box@HDMI-A-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 1720.0;
          cy = 1262.0;
          output = "HDMI-A-1";
          placement_height = 1440.0;
          placement_width = 3440.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        "lockscreen-login-box@eDP-1" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 898.0;
          output = "eDP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings = {
            background_color = "surface_container";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_media_controls = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
          type = "login_box";
        };
        lockscreen-widget-0000000000000001 = {
          box_height = 160.0;
          box_width = 288.0;
          cx = 1720.0;
          cy = 384.0;
          output = "HDMI-A-1";
          placement_height = 1440.0;
          placement_width = 3440.0;
          rotation = 0.0;
          type = "clock";
        };
        lockscreen-widget-0000000000000002 = {
          box_height = 0.0;
          box_width = 0.0;
          cx = 1720.0;
          cy = 720.0;
          output = "HDMI-A-1";
          placement_height = 1440.0;
          placement_width = 3440.0;
          rotation = 0.0;
          type = "calendar";
        };
        lockscreen-widget-0000000000000003 = {
          box_height = 0.0;
          box_width = 0.0;
          cx = 1720.0;
          cy = 1034.0;
          output = "HDMI-A-1";
          placement_height = 1440.0;
          placement_width = 3440.0;
          rotation = 0.0;
          settings = {
            bands = 32;
            show_when_idle = true;
          };
          type = "audio_visualizer";
        };
        lockscreen-widget-0000000000000004 = {
          box_height = 144.0;
          box_width = 256.0;
          cx = 960.0;
          cy = 244.0;
          output = "eDP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          settings.clock_style = "digital";
          type = "clock";
        };
        lockscreen-widget-0000000000000005 = {
          box_height = 256.0;
          box_width = 416.0;
          cx = 944.0;
          cy = 508.0;
          output = "eDP-1";
          placement_height = 1080.0;
          placement_width = 1920.0;
          rotation = 0.0;
          type = "calendar";
        };
      };
      widget_order = [
        "lockscreen-login-box@eDP-1"
        "lockscreen-login-box@HDMI-A-1"
        "lockscreen-widget-0000000000000001"
        "lockscreen-widget-0000000000000002"
        "lockscreen-widget-0000000000000003"
        "lockscreen-widget-0000000000000004"
        "lockscreen-widget-0000000000000005"
      ];
    };
    plugin_settings = {
      "dmopp/nixos-updates" = {
        flake_dir = "/home/archer/nixos";
        nixos_configuration = "Laptop";
        update_command = "tack update && sudo nixos-rebuild switch --flake /home/archer/nixos#Laptop";
      };
      "dmopp/settings-to-nix".target_path = "/home/archer/nixos/modules/wrappedPrograms/noctalia/_noctalia-settings.nix";
      "rylos/usb-manager".open_after_mount = true;
    };
    plugins.enabled = [
      "andrewdems/vpn-manager"
      "noctalia/bitwarden"
      "mindnbytes/nix-status"
      "avivbintangaringga/nix-monitor"
      "dmopp/settings-to-nix"
      "dmopp/nixos-updates"
      "ahmedhossamdev/sticky-notes"
      "yocraft/qrcode"
      "samuelskovbakke/calculator-plus"
      "rylos/usb-manager"
    ];
    shell = {
      avatar_path = "/home/archer/nixos/media/archerymystery.png";
      font_family = "JetBrainsMono Nerd Font";
      launcher.show_app_actions = true;
      screenshot.annotate = false;
    };
    theme = {
      builtin = "Rosé Pine";
      mode = "dark";
      shell_mode = "dark";
      source = "builtin";
      wallpaper_scheme = "m3-content";
    };
    wallpaper = {
      directory = "/home/archer/nixos/media";
      monitor.HDMI-A-1.fill_color = "primary";
    };
    widget = {
      bar.type = "andrewdems/vpn-manager:bar";
      bar_2 = {
        hide_when_empty = false;
        type = "rylos/usb-manager:bar";
      };
      bar_3.type = "ahmedhossamdev/sticky-notes:bar";
      control-center.enabled = false;
      status.type = "mindnbytes/nix-status:status";
      summary.type = "tmelik/system-monitor:summary";
      toggle.type = "lowcache/dropkitty:toggle";
      updates.type = "dmopp/nixos-updates:updates";
      widget.type = "yocraft/qrcode:widget";
      widget_2.type = "conqazht/share-wifi:widget";
    };
  };
  settingsToml = (pkgs.formats.toml { }).generate "noctalia-settings.toml" settings;
in
(pkgs.writeShellScriptBin "noctalia-restore-settings" ''
  set -eu
  PATH=${pkgs.coreutils}/bin:$PATH
  if [ -n "''${NOCTALIA_STATE_HOME:-}" ]; then
    dir="$NOCTALIA_STATE_HOME/noctalia"
  elif [ -n "''${XDG_STATE_HOME:-}" ]; then
    dir="$XDG_STATE_HOME/noctalia"
  else
    dir="$HOME/.local/state/noctalia"
  fi
  mkdir -p "$dir"
  if [ -e "$dir/settings.toml" ]; then
    backup="$dir/settings.toml.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$dir/settings.toml" "$backup"
    echo "Previous settings saved to $backup"
  fi
  tmp=$(mktemp "$dir/.settings.toml.XXXXXX")
  cat ${settingsToml} > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$dir/settings.toml"
  # Skip the first-run wizard; it would write its own choices over the restored ones.
  touch "$dir/.setup-complete"
  echo "Noctalia settings restored to $dir/settings.toml."
  echo "Restart Noctalia so it installs the plugins from the restored settings."
'') // { inherit settings; }
