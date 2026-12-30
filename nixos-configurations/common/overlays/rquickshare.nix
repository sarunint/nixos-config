self: super: {
  rquickshare = let 
    patch = super.fetchpatch2 {
      url = "https://raw.githubusercontent.com/sarunint/nixpkgs/6095870b878ed726ea1c85caf704f15c532d6c38/pkgs/by-name/rq/rquickshare/update-bluer.patch";
      hash = "sha256-ecfZAIa9ElyTwc23oKjry0/2xBPHEYl6TfmUe7Fvm1A=";
    };
    getOptionalAttrs =
      names: attrs: super.lib.getAttrs (super.lib.intersectLists names (super.lib.attrNames attrs)) attrs;
  in 
    super.rquickshare.overrideAttrs (final: prev: {
      patches = prev.patches ++ [ patch ];
      cargoDeps = super.rustPlatform.fetchCargoVendor (
        getOptionalAttrs [
          "name"
          "pname"
          "version"
          "src"
          "srcs"
          "sourceRoot"
          "cargoRoot"
          "preUnpack"
          "unpackPhase"
          "postUnpack"
        ] final
        // {
          patches = final.cargoPatches;
          hash = "sha256-eUi86FgqONXwsx5A5qJlDcGtsJg80tSUjMJJ1FYONTg=";
        }
      );
    });
}