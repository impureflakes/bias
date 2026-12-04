{ self, inputs, ... }:
let
  dark = (builtins.fromJSON (builtins.readFile ./bluehour.json)).dark;

  # bluehour.json is the source of truth; these are just readable names for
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
  };

  mkOptions = lib:
    lib.mapAttrs
      (_: default:
        lib.mkOption {
          type = lib.types.str;
          inherit default;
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
