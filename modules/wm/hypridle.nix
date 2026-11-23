{
    inputs,
    lib,
    ...
}: {
    flake.modules.generic.idle = {
        options.my.idle = {
            dpmsOffSec = lib.mkOption {
                type = lib.types.int;
                default = 300;
                description = "Seconds of inactivity before the panel is powered off.";
            };
            suspendSec = lib.mkOption {
                type = lib.types.nullOr lib.types.int;
                default = 900;
                description = "Seconds before suspend; null disables idle suspend.";
            };
            suspendCommand = lib.mkOption {
                type = lib.types.str;
                default = "systemctl suspend";
                description = ''
                    Command run at the suspend timeout. Hosts with a configured
                    boot.resumeDevice can use suspend-then-hibernate instead.
                '';
            };
        };
    };

    flake.modules.homeManager.hypridle = {
        config,
        lib,
        ...
    }: {
        imports = [inputs.self.modules.generic.idle];

        config.services.hypridle = {
            enable = true;
            systemdTarget = "hyprland-session.target";
            settings = {
                general = {
                    before_sleep_cmd = "hyprctl dispatch dpms off";
                    after_sleep_cmd = "hyprctl dispatch dpms on";
                };
                listener =
                    [
                        {
                            timeout = config.my.idle.dpmsOffSec;
                            on-timeout = "hyprctl dispatch dpms off";
                            on-resume = "hyprctl dispatch dpms on";
                        }
                    ]
                    ++ lib.optional (config.my.idle.suspendSec != null) {
                        timeout = config.my.idle.suspendSec;
                        on-timeout = config.my.idle.suspendCommand;
                        condition_cmd = ''! loginctl show-session $(loginctl list-sessions --no-legend --no-pager | cut -d" " -f1) -p Remote -p State --no-pager | grep -A1 "^Remote=yes" | grep -q "^State=active"'';
                        condition_retry = 30;
                    };
            };
        };
    };
}
