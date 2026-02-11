if status is-interactive
    # Commands to run in interactive sessions can go here

# 	set PATH (string join ':' $PATH (string trim -r -c : (grep -v '^[[:space:]]*$' ~/.my_path | tr '\n' ':')))
# 	alias save-default='cp $argv[1] $argv[1]-default'

	alias nani="nano"

	set -gx PATH $HOME/.local/bin $PATH

	if type -q thefuck
		thefuck --alias | source
		alias fix="fuck"
	end

	abbr -a sai sudo apt install
	abbr -a g git
	abbr -a gi 'git init'
    abbr -a ga 'git add'
    abbr -a gc 'git commit -m'
    abbr -a gs 'git status'
    abbr -a l 'ls -lah'

end


