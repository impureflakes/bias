{ self, inputs, ... }:
let
  dark = (builtins.fromJSON (builtins.readFile ./rosehour.json)).dark;

  # rosehour.json is the source of truth; these are just readable names for
  # the Material tokens apps consume.
  values = {
    primary = dark.mPrimary;
    onPrimary = dark.mOnPrimary;
    secondary = dark.mSecondary;
    onSecondary = dark.mOnSecondary;
    tertiary = dark.mTertiary;
    onTertiary = dark.mOnTertiary;
    error = dark.mError;
    onError = dark.mOnError;
    surface = dark.mSurface;
    onSurface = dark.mOnSurface;
    surfaceVariant = dark.mSurfaceVariant;
    onSurfaceVariant = dark.mOnSurfaceVariant;
    outline = dark.mOutline;
    shadow = dark.mShadow;
    hover = dark.mHover;
    onHover = dark.mOnHover;
    terminal = dark.terminal;
  };

  mkOptions = lib:
    lib.mapAttrs
      (_: default:
        lib.mkOption
          {
            inherit default;
            type = if builtins.isAttrs default then lib.types.attrs else lib.types.str;
          })
      values;
in {
  flake.homeModules.palette = { lib, ... }: {
    options.theme.palette = mkOptions lib;
  };
  flake.nixosModules.palette = { lib, ... }: {
    options.theme.palette = mkOptions lib;
  };
}
