{ pkgs, theme, vars, ... }:

let
  c = theme.colors;

  radius = theme.border.radius;
  inner  = if radius > 2 then radius - 2 else 0;
  sans   = theme.fonts.sansSerif;
  icons  = "Symbols Nerd Font";
  width  = 780;

  banner = pkgs.runCommand "rofi-banner.png" { nativeBuildInputs = [ pkgs.imagemagick ]; } ''
    magick ${theme.wallpaper} \
      -resize ${toString width}x200^ -gravity center -extent ${toString width}x200 \
      -fill black -colorize 25% \
      $out
  '';
in
{
  programs.rofi = {
    enable   = true;
    terminal = vars.apps.terminal;
    theme    = "launcher";

    extraConfig = {
      show-icons          = true;
      icon-theme          = theme.apps.gtk.iconName;
      drun-display-format = "{name}";
      matching            = "fuzzy";
      sort                = true;
      sorting-method      = "fzf";
    };
  };

  xdg.dataFile = {
    "rofi/themes/launcher.rasi".text = ''
      * {
          bg:          ${c.background}f2;
          bg-solid:    ${c.background};
          surface:     ${c.surface0}e6;
          fg:          ${c.foreground};
          muted:       ${c.comment};
          accent:      ${c.primary};
          accent-hi:   ${c.primaryLight};
          accent-soft: ${c.primary}33;
          urgent:      ${c.red};

          background-color: transparent;
          text-color:       @fg;
          font:             "${sans} 12";
      }

      window {
          location:         center;
          anchor:           center;
          width:            ${toString width}px;
          border:           ${toString theme.border.width}px;
          border-color:     @accent;
          border-radius:    ${toString radius}px;
          background-color: @bg;
      }

      mainbox {
          spacing:  0;
          children: [ imagebox, listbox ];
      }

      imagebox {
          padding:          72px 140px;
          background-image: url("${banner}", width);
          children:         [ inputbar ];
      }

      listbox {
          padding:  18px;
          spacing:  12px;
          children: [ message, listview ];
      }

      inputbar {
          padding:          14px 20px;
          spacing:          12px;
          border:           1px;
          border-color:     @accent;
          border-radius:    100px;
          background-color: @bg;
          children:         [ textbox-search, entry ];
      }

      textbox-search {
          expand:         false;
          str:            "󰍉";
          font:           "${icons} 15";
          text-color:     @accent;
          vertical-align: 0.5;
      }

      prompt {
          font:           "${sans} Bold 12";
          text-color:     @accent;
          vertical-align: 0.5;
      }

      entry {
          font:              "${sans} 13";
          placeholder:       "Search apps…";
          placeholder-color: @muted;
          cursor:            text;
          vertical-align:    0.5;
      }

      message {
          padding:          10px 14px;
          border-radius:    ${toString inner}px;
          background-color: @surface;
      }

      listview {
          columns:      5;
          lines:        3;
          spacing:      10px;
          fixed-height: true;
          fixed-columns: true;
          flow:          horizontal;
          scrollbar:    false;
          cycle:        true;
      }

      element {
          orientation:   vertical;
          padding:       16px 8px 12px;
          spacing:       10px;
          border:        1px;
          border-color:  transparent;
          border-radius: ${toString radius}px;
          cursor:        pointer;
          children:      [ element-icon, element-text ];
      }

      element normal.normal, element alternate.normal {
          background-color: transparent;
          text-color:       @fg;
      }

      element normal.active, element alternate.active {
          text-color: @accent-hi;
      }

      element normal.urgent, element alternate.urgent {
          text-color: @urgent;
      }

      element selected.normal, element selected.active {
          background-color: @accent-soft;
          border-color:     @accent;
          text-color:       @fg;
      }

      element selected.urgent {
          background-color: @urgent;
          text-color:       @bg-solid;
      }

      element-icon {
          size:   56px;
          cursor: inherit;
      }

      element-text {
          horizontal-align: 0.5;
          vertical-align:   0.5;
          text-color:       inherit;
          highlight:        bold ${c.primaryLight};
          cursor:           inherit;
      }
    '';

    "rofi/themes/menu.rasi".text = ''
      @import "launcher"

      window {
          width: 380px;
      }

      mainbox {
          padding:  16px;
          spacing:  12px;
          children: [ inputbar, listbox ];
      }

      inputbar {
          padding:          12px 16px;
          border:           0;
          border-radius:    ${toString inner}px;
          background-color: @surface;
          children:         [ prompt, entry ];
      }

      entry {
          placeholder: "Filter…";
      }

      listbox {
          padding: 0;
      }

      listview {
          columns:      1;
          lines:        6;
          spacing:      4px;
          fixed-height: false;
      }

      element {
          orientation:   horizontal;
          padding:       9px 14px;
          border-radius: ${toString inner}px;
          children:      [ element-text ];
      }

      element-text {
          horizontal-align: 0;
      }
    '';

    "rofi/themes/power.rasi".text = ''
      @import "launcher"

      window {
          width: 620px;
      }

      mainbox {
          padding:  18px;
          children: [ listview ];
      }

      listbox {
          padding: 0;
      }

      listview {
          columns:      4;
          lines:        1;
          spacing:      12px;
          fixed-height: false;
      }

      element {
          padding:       22px 0;
          border-radius: ${toString inner}px;
          children:      [ element-text ];
      }

      element normal.normal, element alternate.normal {
          background-color: @surface;
      }

      element-text {
          horizontal-align: 0.5;
          font:             "${sans} Bold 12";
      }
    '';
  };
}
