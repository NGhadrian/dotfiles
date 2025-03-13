if status is-interactive
        # Commands to run in interactive sessions can go here
        # set fish_greeting
        set fish_greeting

        set -gx EDITOR nvim

        # Emulates vim's cursor shape behavior
        # Set the normal and visual mode cursors to a block
        set fish_cursor_default underscore
        # set fish_cursor_default underscore
        # Set the insert mode cursor to a line
        set fish_cursor_insert underscore
        # Set the replace mode cursors to an underscore
        # set fish_cursor_replace_one underscore
        set fish_cursor_replace underscore
        # Set the external cursor to a line. The external cursor appears when a command is started.
        # The cursor shape takes the value of fish_cursor_default when fish_cursor_external is not specified.
        set fish_cursor_external underscore
        # The following variable can be used to configure cursor shape in
        # visual mode, but due to fish_cursor_default, is redundant here
        # set fish_cursor_visual block

        # Vi mode
        fish_vi_key_bindings
        # Emacs mode
        # fish_default_key_bindings

        # ========================================================================================

        # ALIASES
        # alias automatically appends $argv, so that all parameters used with the alias are passed to the actual command.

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

        # Czkawka
        alias cz 'rs czkawka-gui .'

        # Redshift
        alias reds 'redshift -rPO'
        alias redx 'redshift -x'

        # X11
        alias noblackscreen 'xset s off -dpms'
        alias screenoff 'sleep 1; xset dpms force off'
        alias xserver 'startx ~/.xinitrc'

        # Wayland
        alias waylandplasma '/usr/lib/plasma-dbus-run-session-if-needed /usr/bin/startplasma-wayland'

        # USB mount
        alias mu 'udisksctl mount --block-device /dev/sda1'
        alias uu 'udisksctl unmount --block-device /dev/sda1'

        # HDMI monitor
        # alias start-HDMI 'xrandr --output HDMI-1-0 --mode 1366x768 --auto --right-of eDP-1 && sleep 2 && leftwm command SoftReload'
        # alias stop-HDMI 'xrandr --output HDMI-1-0 --off && sleep 2 && leftwm command SoftReload'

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
        alias sp 'sudo pacman'
        alias scpo 'sudo systemctl poweroff'
        alias scre 'sudo systemctl reboot'

        # Neovide
        alias v 'rs neovide'
        alias vv 'neovide -- +"Telescope oldfiles" &>/dev/null &; disown'
        # Neovim
        alias n 'nvim'
        alias nn 'nvim +"Telescope oldfiles"'

        # Animated background
        alias animvid-gpu 'xwinwrap -g 1920x1080 -ov -ni -s -nf -un -fs -b -- mpv --hwdec=vdpau --vo=gpu --gpu-context=x11 -wid WID --loop --no-border --no-config --no-window-dragging --no-input-default-bindings --no-osd-bar --no-sub --no-audio'

        # Trash
        alias tl 't list'
        alias te 't empty'
        alias ts 't size'
        alias tre 't restore'

        # Brightness
        function kl --description "Keyboard led control"
                if test -z $argv
                        set -f led (brightnessctl --device="platform::kbd_backlight" get)
                        if test $led = "1"
                                brightnessctl --device="platform::kbd_backlight" set 0 > /dev/null
                        else
                                brightnessctl --device="platform::kbd_backlight" set 1 > /dev/null
                        end
                else if test $argv = "1"
                        brightnessctl --device="platform::kbd_backlight" set 1 > /dev/null
                else if test $argv = "0"
                        brightnessctl --device="platform::kbd_backlight" set 0 > /dev/null
                end
        end

        function br --description "Set brightness"
                if test -z $argv
                        brightnessctl info | grep "Current brightness" | cut -d' ' -f 4
                else
                        brightnessctl set $argv% > /dev/null
                end
        end

        # Bluetoothctl
        function bl --description "Bluetooth control"
                if test -z $argv
                        bluetoothctl show | gr --color=never "Powered"
                else if test $argv = "d"
                        bluetoothctl disconnect
                else if test $argv = "r"
                        bluetoothctl disconnect; sleep 1; bluetoothctl connect 00:18:09:FE:CC:7F || bluetoothctl connect 3E:1A:D0:81:A0:79
                else if test $argv = "c"
                        bluetoothctl connect 00:18:09:FE:CC:7F || bluetoothctl connect 3E:1A:D0:81:A0:79
                else if test $argv = "s"
                        bluetoothctl show
                else if test $argv = "1"
                        if test (rfkill --output DEVICE,SOFT | grep "hci0" | awk '{print $2}') = "blocked"
                                rfkill unblock bluetooth
                        else
                                bluetoothctl power on
                        end
                else if test $argv = "0"
                        bluetoothctl disconnect; bluetoothctl power off
                end
        end

        # ========================================================================================

        # function prime-run --description "Run program using the nvidia GPU"
        #     __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia __VK_LAYER_NV_optimus=NVIDIA_only $argv
        # end

        function xc --description "Pipe to clipboard"
                xclip -selection c
        end

        function makedir --description "Make a new directory and cd into it"
                mkdir -p "$argv" && cd "$argv"
        end

        function extract --description "Extract archives"
                if test -f "$argv"
                        switch "$argv"
                                case "*.tar.gz"
                                        tar -xzvf "$argv"
                                case "*.tar.xz"
                                        tar -xJvf "$argv"
                                case "*.bz2"
                                        bunzip2 "$argv"
                                case "*.rar"
                                        unrar x "$argv"
                                case "*.tar"
                                        tar -xvf "$argv"
                                case "*.tbz2"
                                        tar -xjvf "$argv"
                                case "*.tgz"
                                        tar -xzvf "$argv"
                                case "*.zip"
                                        unzip "$argv"
                                case "*.Z"
                                        uncompress "$argv"
                                case "*.7z"
                                        7z x "$argv"
                                case "*"
                                        printf "%s" "Unrecognized file extension"
                        end
                else
                        printf "%s" "The file does not exist"
                end
        end

        function hi --description "Search history file for a command"
                history | fzf --no-sort --exact --no-mouse --tmux 80%,60% --height=50% --reverse | read -l result

                if test $result
                        commandline -rb $result
                end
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

        # Zathura
        # function za --description "Open documents with zathura and fzf"
        #         set result ( find ~/Documents/Library/ -type f | fzf --tmux 80%,60% --reverse --no-mouse --height=50% )
        #         if test $status -eq 0
        #                 zathura $result &>/dev/null &; disown
        #         end
        # end

        # Tmux
        function tx --description "Reatach to a session or create a new one"
                tmux list-sessions > /dev/null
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

        function y
                set tmp (mktemp -t "yazi-cwd.XXXXXX")
                yazi $argv --cwd-file="$tmp"
                echo -e -n "\x1b[\x34 q" # changes to steady underline
                if set cwd (command cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
                        builtin cd -- "$cwd"
                end
                rm -f -- "$tmp"
        end

        # =====================================================================

        # KEYBINDINGS

        bind --mode insert \ep 'pulsemixer; echo; commandline -f repaint'
        bind --mode insert \em 'cmus; echo; commandline -f repaint'
        bind --mode insert \er 'ranger; echo; commandline -f repaint'
        bind --mode insert \ey 'yazi; echo -e -n "\x1b[\x34 q"; commandline -f repaint'
        bind --mode insert \ee 'nvim .; echo; commandline -f repaint'
        bind --mode insert \ew 'rs flatpak run com.brave.Browser; echo; commandline -f repaint'
        bind --mode insert \ei 'rs flatpak run com.brave.Browser --incognito; echo; commandline -f repaint'
        bind --mode insert \et 'tx; echo; commandline -f repaint'
        bind --mode insert \ek 'kl; echo; commandline -f repaint'
        bind --mode insert \eh 'hi; echo; commandline -f repaint'
        # bind --mode insert \ed 'za; echo; commandline -f repaint'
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
        fish_add_path ~/.cargo/bin ~/.ghcup/bin /var/lib/flatpak/exports/bin ~/.config/emacs/bin

        # Init zoxide (cd)
        zoxide init fish | source
        # Init starship prompt (must be last)
        starship init fish | source

end
