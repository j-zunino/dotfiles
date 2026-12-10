{...}: {
    flake.modules.nixos.keyd = {
        services.keyd = {
            enable = true;

            keyboards.default = {
                ids = ["*"];

                settings = {
                    global = {overload_tap_timeout = 200;};
                    main = {
                        capslock = "overload(control, esc)";
                        space = "overloadt(layer1, space, 200)";
                        leftbrace = "backspace"; # `´`
                        apostrophe = "enter"; # `{`
                    };

                    altgr = {
                        grave = "toggle(plain)"; # AltGr + |
                    };

                    plain = {
                        capslock = "capslock";
                        space = "space";
                        leftbrace = "leftbrace";
                        apostrophe = "apostrophe";
                    };

                    layer1 = {
                        # left hand
                        q = "G-minus"; # \
                        w = "S-6"; # &
                        e = "grave"; # |
                        r = "S-4"; # $
                        t = "S-3"; # #
                        a = "S-1"; # !
                        s = "102nd"; # <
                        d = "S-102nd"; # >
                        f = "S-0"; # =
                        g = "minus"; # '
                        z = "G-rightbrace"; # ~
                        x = "macro(G-backslash space)"; # `
                        c = "G-q"; # @
                        v = "S-minus"; # ?
                        b = "S-5"; # %

                        # right hand
                        y = "S-slash"; # _
                        u = "apostrophe"; # {
                        i = "backslash"; # }
                        o = "S-apostrophe"; # [
                        p = "S-backslash"; # ]
                        h = "S-2"; # "
                        j = "S-8"; # (
                        k = "S-9"; # )
                        l = "S-comma"; # ;
                        semicolon = "S-dot"; # :
                        n = "S-7"; # /
                        m = "S-rightbrace"; # *

                        leftbrace = "leftbrace";
                        apostrophe = "apostrophe";
                    };
                };
            };
        };
    };
}
