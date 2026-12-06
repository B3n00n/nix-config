let
  removeHash  = hex: builtins.replaceStrings [ "#" ] [ "" ] hex;
  renderLines = fmt: attrs: builtins.concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs fmt attrs));
in
{
  hyprRgb  = hex: "rgb(${removeHash hex})";
  hyprRgba = hex: alpha: "rgba(${removeHash hex}${alpha})";

  cssDefineColors = attrs: renderLines (name: value: "@define-color ${name} ${value};") attrs + "\n";
  cssRootVars     = attrs: ":root {\n" + renderLines (name: value: "  ${name}: ${value};") attrs + "\n}\n";
}
