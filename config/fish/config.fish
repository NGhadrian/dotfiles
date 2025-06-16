if status is-interactive

        set fish_greeting
        set -gx EDITOR nvim

        # Emulates vim's cursor shape behavior
        # Set the normal and visual mode cursors to a block
        set fish_cursor_default block
        # Set the insert mode cursor to a line
        set fish_cursor_insert line
        # Set the replace mode cursors to an underscore
        set fish_cursor_replace_one underscore
        set fish_cursor_replace underscore
        # Set the external cursor to a line. The external cursor appears when a command is started.
        # The cursor shape takes the value of fish_cursor_default when fish_cursor_external is not specified.
        set fish_cursor_external line
        # The following variable can be used to configure cursor shape in
        # visual mode, but due to fish_cursor_default, is redundant here
        set fish_cursor_visual block

        # Vi mode
        fish_vi_key_bindings
        # Emacs mode
        # fish_default_key_bindings

        # ========================================================================================

        # Tmux
        alias tm 'tmux'

        # Git
        alias gs 'git status'
        alias gcl 'git clone'
        alias gl 'git log --oneline --decorate --graph'
        alias gp 'git push'
        alias gd 'git diff'
        alias ga 'git add .'
        alias gco 'git commit'
        alias gb 'git branch'
        alias gc 'git checkout'

        # Grep
        alias gr 'grep -iE'

        # Terminal
        alias .. 'z ..'
        alias ... 'z ../..'
        alias cd 'z'
        alias ls 'exa'
        alias l 'exa -l'
        alias la 'exa -la'
        alias lr 'exa -lR'
        alias cat 'bat'
        alias j 'jobs'
        alias jj 'kill (jobs -p)'
        alias ti 'date +"%R"'

        # Sudo
        alias sc 'sudo systemctl'

        alias n 'nvim'
        # alias nn 'nvim +"Telescope oldfiles"'

        # Trash
        alias tl 't list'
        alias te 't empty'
        alias ts 't size'
        alias tre 't restore'

        function xc --description "Pipe to clipboard"
                xclip -selection c
        end

        function makedir --description "Make a new directory and cd into it"
                mkdir -p "$argv" && cd "$argv"
        end

        function hi --description "Search history file for a command"
                history | fzf --no-sort --exact --no-mouse --tmux 80%,60% --height=50% --reverse | read -l result

                if test $result
                        commandline -rb $result
                end
        end

        # Tmux
        function tx --description "Reatach to a session or create a new one"
                tmux list-sessions &> /dev/null
                if test $status -eq 0
                        tmux attach -d -t ( tmux list-sessions | fzf --reverse --no-mouse | cut -d' ' -f1 )
                else
                        tmux new-session
                end
        end

        function workspace --description "Create a tmux session for git projects"
                set SELECTED_PROJECT ( find ~/Documents/workspace/ -name .git -type d | sed 's/\/.git//g' | fzf --no-sort --exact --no-mouse --reverse )
                set NEW_SESSION ( echo $SELECTED_PROJECT | sed 's/.*\///g' )
                set LAST_DIR (pwd)

                cd $SELECTED_PROJECT
                tmux new-session -A -s $NEW_SESSION
                echo -e -n "\x1b[\x34 q" # changes to steady underline
                cd $LAST_DIR
        end

        function r --description "Ranger change dir"
                set tempfile '/tmp/chosendir'
                ranger --choosedir=$tempfile (pwd)

                if test -f $tempfile
                        if [ (cat $tempfile) != (pwd) ]
                                cd (cat $tempfile)
                        end
                end

                rm -f $tempfile
        end

        # =====================================================================

        # KEYBINDINGS

        bind --mode insert \er 'ranger; echo; commandline -f repaint'
        bind --mode insert \ee 'nvim .; echo; commandline -f repaint'
        bind --mode insert \et 'tx; echo; commandline -f repaint'
        bind --mode insert \eh 'hi; echo; commandline -f repaint'
        bind --mode insert \ej 'jobs; echo; commandline -f repaint'
        bind --mode insert \ez 'zi; echo; commandline -f repaint'
        bind --mode insert \el 'echo; l; echo; commandline -f repaint'
        bind --mode insert \eu 'workspace; echo; commandline -f repaint'
        bind --mode insert \ex 'exit'
        bind --mode insert \ec 'exit'
        bind --mode insert --sets-mode default kj 'commandline -f repaint'
        bind --mode insert --sets-mode default kk 'commandline -f repaint'

        bind --mode insert \cf accept-autosuggestion

        # =====================================================================

        # Update PATH
        # fish_add_path ~/.cargo/bin ~/.ghcup/bin /var/lib/flatpak/exports/bin ~/.config/emacs/bin

        # Init zoxide (cd)
        zoxide init fish | source
        # Init starship prompt (must be last)
        starship init fish | source

end
