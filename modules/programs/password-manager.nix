{inputs, ...}: {
    flake.modules.homeManager.password-manager = {pkgs, ...}: {
        nixpkgs.overlays = [
            inputs.bramble.overlays.default
            (final: prev: {
                bramble = prev.bramble.overrideAttrs (old: {
                    buildInputs = (old.buildInputs or []) ++ [final.aws-lc];
                });
            })
        ];
        home.packages = [pkgs.bramble];
    };
}
