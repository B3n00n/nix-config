{ lib, vars, ... }:

let
  assoc = desktop: types: lib.genAttrs types (_: [ desktop ]);

  nvimMimeTypes = [
    "text/plain"
    "text/x-log"
    "application/x-shellscript"
  ];
in
{
  xdg = {
    userDirs = {
      enable            = true;
      createDirectories = true;
    };

    configFile."xfce4/helpers.rc".text = ''
      TerminalEmulator=${vars.apps.terminal}
    '';

    mimeApps = {
      enable              = true;
      defaultApplications =
        assoc "nvim.desktop" nvimMimeTypes
        // assoc "imv.desktop" [
          "image/png"
          "image/jpeg"
          "image/gif"
          "image/webp"
          "image/bmp"
          "image/tiff"
          "image/svg+xml"
        ]
        // assoc "mpv.desktop" [
          "audio/mpeg"
          "audio/wav"
          "audio/x-wav"
          "audio/flac"
          "audio/ogg"
          "audio/mp4"
          "audio/aac"
          "audio/opus"
          "audio/webm"
          "video/mp4"
          "video/x-matroska"
          "video/webm"
          "video/quicktime"
          "video/x-msvideo"
        ]
        // assoc "writer.desktop" [
          "application/msword"
          "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
          "application/vnd.oasis.opendocument.text"
          "application/rtf"
        ]
        // assoc "calc.desktop" [
          "application/vnd.ms-excel"
          "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
          "application/vnd.oasis.opendocument.spreadsheet"
        ]
        // assoc "impress.desktop" [
          "application/vnd.ms-powerpoint"
          "application/vnd.openxmlformats-officedocument.presentationml.presentation"
          "application/vnd.oasis.opendocument.presentation"
        ]
        // assoc "org.pwmt.zathura-pdf-mupdf.desktop" [ "application/pdf" ];
    };

    dataFile."applications/nvim.desktop".text = ''
      [Desktop Entry]
      Name=Neovim
      GenericName=Text Editor
      Comment=Edit text files
      Exec=${vars.apps.terminal} nvim %F
      Terminal=false
      Type=Application
      Icon=nvim
      Categories=Utility;TextEditor;
      MimeType=${lib.concatStringsSep ";" nvimMimeTypes};
    '';
  };
}
