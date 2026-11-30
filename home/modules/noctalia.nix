{ config, inputs, pkgs, ... }:

{
  xdg.configFile."noctalia/config.toml".text = ''
    [plugins]
    enabled = ["andrewdems/vpn-manager"]
    auto_update = "none"

    [[plugins.source]]
    name = "andrewdems"
    kind = "path"
    location = "${inputs.noctalia-plugins}"
    enabled = true
  '';

  xdg.configFile."noctalia/palettes/sky-anime-mc.json".text = builtins.toJSON {
    dark = {
      mPrimary = "#79d7c1";
      mOnPrimary = "#00382e";
      mSecondary = "#aacec3";
      mOnSecondary = "#14362e";
      mTertiary = "#d0bcff";
      mOnTertiary = "#372463";
      mError = "#ffb4ab";
      mOnError = "#690005";
      mSurface = "#101413";
      mOnSurface = "#dfe3e0";
      mSurfaceVariant = "#1c211f";
      mOnSurfaceVariant = "#bdc9c4";
      mOutline = "#3e4945";
      mShadow = "#000000";
      mHover = "#d0bcff";
      mOnHover = "#372463";
    };
    light = {
      mPrimary = "#006152";
      mOnPrimary = "#ffffff";
      mSecondary = "#43655c";
      mOnSecondary = "#ffffff";
      mTertiary = "#5d4b8c";
      mOnTertiary = "#ffffff";
      mError = "#ba1a1a";
      mOnError = "#ffffff";
      mSurface = "#f6faf7";
      mOnSurface = "#181d1b";
      mSurfaceVariant = "#ebefec";
      mOnSurfaceVariant = "#3e4945";
      mOutline = "#bdc9c4";
      mShadow = "#000000";
      mHover = "#5d4b8c";
      mOnHover = "#ffffff";
    };
  };
}
