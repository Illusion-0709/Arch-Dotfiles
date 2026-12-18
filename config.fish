if status is-interactive
    # Commands to run in interactive sessions can go here
   set fish_greeting
end

starship init fish | source

function starship_transient_prompt_func
    starship module character
end

# yazi startup
function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	command yazi $argv --cwd-file="$tmp"
	if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
		builtin cd -- "$cwd"
	end
	command rm -f -- "$tmp"
end

set -gx EDITOR nvim
set -gx VISUAL "code --wait"

enable_transience
