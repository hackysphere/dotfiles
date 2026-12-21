if status is-interactive
	fish_config theme choose catppuccin-mocha

	fish_add_path -P ~/.local/bin ~/go/bin ~/.local/share/JetBrains/Toolbox/scripts
	set -x VISUAL nvim
	set -x EDITOR nvim

	abbr ks kitten ssh
	abbr lzg lazygit
	abbr compose docker compose
	abbr l "lsd -lg"
	alias ll "lsd -l"
	alias la "lsd -al"
	alias lg "lsd -alg"

	alias datawriting "watch -n1 'cat /proc/meminfo | grep Dirty'"
	alias metadataclear "exiftool -all= --icc_profile:all -tagsfromfile @ -colorspacetags"
	alias tmpdir "builtin cd (mktemp -d)"
	alias bgrun "systemd-run --user"

	abbr cat bat
	abbr ls lsd

	function tsreload
		# this section is all joined so that it all depends on the previous commands
		nmcli connection up nano-wg && sudo systemctl restart tailscaled && echo "Waiting for tailscale to reload" && sleep 5
		nmcli connection down nano-wg
	end

	function updatevendorgit
		set prevdir $PWD

		for i in $HOME/Documents/Repos/VENDOR/**/.git
			echo $i;
			# using the builtin otherwise zoxide gets in a bad state
			builtin cd $i/..;
			git pull;
		end

		cd "$prevdir"
	end

	function oc-mini
		set prevdir $PWD
		tmpdir
		opencode mini --agent general
		builtin cd "$prevdir"
	end

	set -x _ZO_EXCLUDE_DIRS $HOME:/tmp/*
	zoxide init fish | source
end
