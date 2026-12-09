{...}: {
    flake.modules.homeManager.starship = {lib, ...}: {
        programs.starship = {
            enable = true;
            settings = {
                add_newline = true;
                format = lib.concatStrings [
                    "$hostname"
                    "$directory"
                    "$git_branch"
                    "$git_status"
                    "$character"
                ];

                directory = {
                    format = "[$path]($style) ";
                    style = "green";
                    truncate_to_repo = false;
                    truncation_symbol = "…/";
                };

                git_branch = {
                    format = "[$branch(:$remote_branch)]($style)";
                    style = "bright-black";
                };

                git_status = {
                    format = "[$ahead_behind$all_status]($style) ";

                    diverged = "[↕](bright-black)";
                    ahead = "[↑](bright-black)";
                    behind = "[↓](bright-black)";
                    modified = "[*](bright-black)";
                    staged = "[+](bright-black)";
                    conflicted = "[!!](bright-black)";
                    untracked = "[??](bright-black)";
                    renamed = "";
                    deleted = "";
                    stashed = "";
                };

                hostname = {
                    ssh_only = true;
                    ssh_symbol = "";
                    format = "[$ssh_symbol]($style) ";
                    style = "bright-black";
                };

                character = {
                    success_symbol = "[\\$](bright-white)";
                    error_symbol = "[\\$](bright-white)";
                    vimcmd_symbol = "[■](bright-black)";
                };
            };
        };
    };

    flake.modules.homeManager.zsh = {
        programs.starship.enableZshIntegration = true;
    };
}
