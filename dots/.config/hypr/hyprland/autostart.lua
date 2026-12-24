local M = {}

M.commands = {
	"dbus-update-activation-environment --systemd --all WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
	"/usr/lib/pam_kwallet_init && uwsm app -- kwalletd6",
	"systemctl --user start hyprpolkitagent",

	"uwsm app -- clipse -listen",
	"uwsm app -- wl-clip-persist --clipboard regular",
	"uwsm app -- swayosd-server",
	"uwsm app -- nm-applet",
	"uwsm app -- blueman-applet",
	"uwsm app -- kdeconnect-indicator",
	"uwsm app -- udiskie",
	"uwsm app -- solaar",

	"uwsm app -- waybar",
	"uwsm app -- hypridle",
	"uwsm app -- wpaperd",
	"uwsm app -- dunst",
}

function M.autostart()
	hl.on("hyprland.start", function()
		for _, command in ipairs(M.commands) do
			hl.exec_cmd(command)
		end
	end)
end

return M
