{...}: {
    config.flake.factory.user = {
        name,
        groups ? ["wheel"],
        stateVersion ? "24.05",
    }: {
        nixos."users-${name}" = {pkgs, ...}: {
            system.stateVersion = stateVersion;
            users.users.${name} = {
                isNormalUser = true;
                extraGroups = groups;
                shell = pkgs.zsh;
            };
        };

        homeManager."users-${name}" = {
            home = {
                username = name;
                homeDirectory = "/home/${name}";
                inherit stateVersion;
            };
        };
    };
}
