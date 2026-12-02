set -g fish_greeting ""
if status is-login
    set TTY1 (tty)
    if string match --quiet "$TTY1" "/dev/tty1"
        set -gx QT_FONT_DPI 144
        exec sway &>~/.Wsession.errors
    end
    # [ "$TTY1" = /dev/tty1 ] && exec sway &>~/.Wsession.errors
end

function fish_user_key_bindings
    bind \cc cancel-commandline
end

# if status --is-interactive
#     set output (swaymsg -t get_outputs | jq -r '..|try select(.focused == true) | .name')
#     if string match --quiet 'eDP-1' "$output"
# 	# notify-send "is eDP-1"
# 	alacritty msg config -w $ALACRITTY_WINDOW_ID  'font.size = 14.5'
#     end
# end

# Environment variables
#set -gx MOAR "--style=gruvbox"
#set -gx PAGER moar
set -gx EDITOR nvim
set -gx DIFFPROG 'nvim -d'
set -gx BROWSER firefox
set -gx SUDO_PROMPT "$(tput setaf 2 bold)Say Please:$(tput sgr0) "
# X = leave content on-screen
# F = quit automatically if less than one screenfull
# R = raw terminal characters (fixes git diff)
#     see http://jugglingbits.wordpress.com/2010/03/24/a-better-less-playing-nice-with-git/
set -gx LESS '-i -j .25 -R'
set -gx DIRENV_LOG_FORMAT ''
set -gx GPG_TTY (tty)

# abbreviations
abbr -a e helix
abbr -a n nvim
abbr -a g git
abbr -a m make
abbr -a o xdg-open
abbr -a c cargo
abbr -a lka 'linank -a'
abbr -a ta 'task add'
abbr -a np "hugo new posts/(date +%Y-%m-%d)-"
abbr -a irc senpai
abbr -a stb 'sudo systemctl start bluetooth'
abbr -a hexedit 'hexedit -l16'
abbr -a ymd 'date -u +%Y-%m-%d'
abbr -a sb 'sudo systemctl start bluetooth'
abbr -a hb 'sudo systemctl stop bluetooth'
abbr -a ping9 'ping 9.9.9.9'
abbr -a mailsync 'mbsync -a && notmuch new'
abbr -a orphans 'pacman -Qdt'
abbr -a fwcam 'mpv --cache=no --demuxer-lavf-format=video4linux2 --demuxer-lavf-o=video_size=1920x1080,input_format=mjpeg av://v4l2:/dev/video0'
abbr -a bins 'cd $HOME/.local/bin/'
abbr -a sbt 'sudo systemctl start bluetooth'

alias hx="helix"
alias hxconf="helix ~/.config/helix/config.toml"
alias rgi='rg -i'
alias fishconf='$EDITOR ~/.config/fish/config.fish'
alias sshconf='$EDITOR ~/.ssh/config'
alias nvimconf='$EDITOR ~/.config/nvim/init.lua'
alias alaconf='$EDITOR ~/.config/alacritty/alacritty.toml'
alias swayconf='$EDITOR ~/.config/sway/config'
alias muttconf='$EDITOR ~/.config/neomutt/neomuttrc'
#alias dl4='yt-dlp -f mp4 -o "%(title)s.%(ext)s"'
alias dl4='yt-dlp -t mp4 -o "%(title)s.%(ext)s"'
alias dl3='yt-dlp -f "ba" -x --audio-format mp3 -o "%(title)s.%(ext)s"'
alias duh='du -md1 2>/dev/null | sort -g'
alias digx='dig +short -x'
alias tcplisten='netstat -ap tcp | grep LISTEN'
alias cvpn='sudo systemctl start wg-quick@wg0; kill -USR1 i3status'
alias dvpn='sudo systemctl stop wg-quick@wg0; kill -USR1 i3status'
alias cair='bluetoothctl connect (bluetoothctl devices | rg AirPods | cut -d" " -f2)'
alias dair='bluetoothctl disconnect (bluetoothctl devices | rg AirPods | cut -d" " -f2)'
alias csony='bluetoothctl connect (bluetoothctl devices | rg WH-1000XM3 | cut -d" " -f2)'
alias dsony='bluetoothctl disconnect (bluetoothctl devices | rg WH-1000XM3 | cut -d" " -f2)'
alias cbose='bluetoothctl connect (bluetoothctl devices | rg "Bose QC45" | cut -d" " -f2)'
alias chua='bluetoothctl connect (bluetoothctl devices | rg "FreeBuds" | cut -d" " -f2)'
alias dbose='bluetoothctl disconnect (bluetoothctl devices | rg "Bose QC45" | cut -d" " -f2)'
alias bld='bluetoothctl devices | cut -f2 -d" " | while read uuid; bluetoothctl info $uuid; end|grep -e "Device\|Connected\|Name"'
alias cls="clear && printf '\e[3J'"
alias fixme='$EDITOR ~/notes/fm/fixme.md'
alias lg='lazygit'
alias news='newsboat'
alias dn='$EDITOR ~/notes/daily-notes/(date +%Y-%m-%d).md'
alias tn='$EDITOR ~/notes/daily-notes/(date --date="tomorrow" +%Y-%m-%d).md'
alias yn='$EDITOR ~/notes/daily-notes/(date --date="yesterday" +%Y-%m-%d).md'
alias uid='head -c30 /dev/urandom | base64 | tr -d "=/"'
alias pandock='docker run --rm -v "$(pwd):/data" -u $(id -u):$(id -g) pandoc/extra'
# alias mmut='mailsync.sh && mut'
alias mmail='mail sync'
alias jour='$EDITOR ~/notes/journal.md'
#alias man='if test (tput cols) -gt 80; set -gx MANWIDTH 80; else; set -e MANWIDTH; end && man'
#alias cal='nvim +0 +/$(date -I) +nohl calendar.txt
alias ccc '$EDITOR ~/notes/39c3/notes.md'
alias mov '$EDITOR movie-list.txt'
alias reading '$EDITOR ~/reading-list.md'
alias movies '$EDITOR movie-list.txt'
alias todos '$EDITOR ~/nc/todo.txt'
alias research '$EDITOR ~/nc/todo.research.txt'
alias thesis '$EDITOR ~/nc/AIM/thesis/thesis.md'
alias thunarr 'thunar . &>/dev/null &; disown'

# git
alias gss='git status -s'
alias gd='git diff'
alias gds='git diff --cached'
alias gc='git commit -sv'
alias gapa='git add -p'
alias gl='git pull'
alias grv='git remote -v'
alias gcm='git checkout main 2>/dev/null || git checkout master 2>/dev/null || sh -c ">&2 echo Could not find branch main or master"'
alias gco='git checkout'
alias gcb='git checkout -b'
alias glodse='git log --graph --date=short --pretty=\'%Cred%h%C(auto)%d %s %C(blue)(%ad) %C(yellow)[%an]\''
alias gcpr='git fetch upstream && checkout_pr '
alias gbv='git branch -vva'
alias monitor-name='swaymsg -t get_outputs | jq -r "..|try select(.focused == true) | .name"'

function checkout_pr -a pr
    git checkout pr/"$pr"
    # extend this to reset changes of this branch to the commit where this branch started
    # something like. this assumes branch main as parent
    # set base $(git merge-base HEAD main)
    # git reset "$base"
end

function bopen -a filename
    nohup xdg-open "$filename" &>/dev/null &
end

# Usage:
# $ reminder 'Tue 14:00' "some message"
function reminder -a message time -d "Sets up a one timer reminder that displays a notification"
    # if time starts with a number, prepend today's day before the time
    # "14:00" -> "Sat 14:00" to make it a valid system calendar time
    # if string match -qr '^[0-9]' "$time"
    #     # get week day of today. e.g. Sat, Sun, ...
    #     set time "$(date +%a) $time"
    # end

    set random_str (head -c10 /dev/urandom | base64 | tr -d '/+=')
    set unit "remind-me-$random_str"

    systemd-run --user \
        --unit="$unit" \
        --on-calendar="$time" \
        /usr/bin/sh -c "notify-send --urgency critical \"Reminder\" \""$message"\" && systemctl --user stop $unit.timer"
end

# list reminders
function reminder-ls
    systemctl --user list-timers | rg 'remind-me-[^\s]+\.service'
end

function reminder-stop-all
    for reminder in (systemctl --user list-timers | rg -o 'remind-me-[^\s]+\.timer')
        systemctl --user stop $reminder
    end
end

function rebuild -a file -d "Watch the given Markdown file for modications and rebuild with pandoc template eisvogel"
    set filestem (basename -s ".md" "$file")
    set fileout "$filestem.pdf"
    while true
        inotifywait -e modify "$file" 2>/dev/null
        echo "Rebuilding '$fileout'"
        pandock --template eisvogel --listings -o "$fileout" "$file"
    end
end

if command -v ip >/dev/null
    alias ipa='ip -c addr show'
    alias ipr='ip -c route show'
    alias ipr6='ip -c -6 route show'
end

if command -v yay >/dev/null
    alias up='yay -Syu'
    alias s='yay -Ss'
    alias si='yay -Si'
    alias i='yay -S'
    alias u='yay -Runs'
    alias q='yay -Qi'
    alias pacs='pacman -Ss'
else
    alias up='sudo pacman -Syu'
    alias s='pacman -Ss'
    alias si='pacman -Si'
    alias i='sudo pacman -S'
    alias u='sudo pacman -Runs'
    alias q='pacman -Qi'
end

if command -v eza >/dev/null
    abbr -a l eza
    abbr -a ll 'eza -lg --git '
    abbr -a llsort 'eza -lg --git --time-style "+%Y-%m-%d %H:%M" --sort=modified --group-directories-first'
    abbr -a la 'eza -lag --git --time-style "+%Y-%m-%d %H:%M" --sort=modified --group-directories-first'
else
    abbr -a l ls
    abbr -a ll 'ls -l'
    abbr -a la 'ls -la'
end

# Type d to move up to top parent dir which is a repository
function d
    while test $PWD != /
        if test -d .git
            break
        end
        cd ..
    end
end

# Fish git prompt
set __fish_git_prompt_showuntrackedfiles yes
set __fish_git_prompt_showdirtystate yes
set __fish_git_prompt_showstashstate ''
set __fish_git_prompt_showupstream none

# Color manpage
# 1=red, 2=green, 4=blue
# 3=foreground, 4=background
# 38,39 special cases
# 30 = black
# 31 = red
# 32 = green
# 33 = yellow
# 34 = blue
# 35 = Magenta
# 36 = cyan
# 43 = yellow

# setenv LESS_TERMCAP_md \e'[1;32m' # start bold
# setenv LESS_TERMCAP_me \e'[0m' # end bold
# setenv LESS_TERMCAP_us \e'[1;36m' # start underline
# setenv LESS_TERMCAP_ue \e'[0m' # end underline
# setenv LESS_TERMCAP_so \e'[01;30;43m' # start stand out. (search) black text, yellow background.
# setenv LESS_TERMCAP_se \e'[0m' # end stand out
# setenv LESS_TERMCAP_mb \e'[1;32m' # begin blinking

# function set_man_width
#     set -x MANWIDTH (if test (tput cols) -gt 80; echo -n 80; else; echo -n 0; end)
# end

setenv MANWIDTH 80

# FZF environment vars
# setenv FZF_DEFAULT_COMMAND 'fd --type file --follow'
setenv FZF_CTRL_T_COMMAND 'fd --type file --follow'
setenv FZF_DEFAULT_OPTS '--height 30%'

# do not shorten pwd
set -g fish_prompt_pwd_dir_length 0

function fish_prompt
    set last_status $status
    # VIRTUAL_ENV_PROMPT is set by `pipenv shell`. If set, the venv is already shown in the prompt.
    if set -q VIRTUAL_ENV and not set -q VIRTUAL_ENV_PROMPT
        set venv_name (basename "$VIRTUAL_ENV")
        set short_venv_name "("(string split -r -m1 '-' "$venv_name")[1]") "
    end

    if set -q IN_NIX_SHELL
        set nix_prefix "[NIX] "
    end

    if test $last_status -eq 0
        set display_status (set_color green) '|' (set_color normal)
    else
        set display_status (set_color red) '['$last_status']' (set_color normal)
    end

    #echo -ns "$short_venv_name" (set_color brblack) '['(date "+%H:%M")'] ' (set_color yellow) (prompt_pwd) (set_color green) (__fish_git_prompt) (if test $last_status -eq 0; set_color green; else; set_color red; end) ' | ' (set_color normal)

    echo -ns "$nix_prefix" "$short_venv_name" '['(date "+%H:%M")'] ' (set_color yellow) (prompt_pwd) (set_color green) (__fish_git_prompt) "$display_status"
end

# function fish_greeting
# end

# [ -f /usr/share/autojump/autojump.fish ]; and source /usr/share/autojump/autojump.fish
zoxide init fish | source

# enable direnv
direnv hook fish | source

# only start ssh-agent if not running already
# if test -z (pgrep ssh-agent)
#     eval (ssh-agent -c | sed 's/^echo.*//')
#     # export vars accross all fish shells (-U)
#     set -gx SSH_AUTH_SOCK $SSH_AUTH_SOCK
#     set -gx SSH_AGENT_PID $SSH_AGENT_PID
# end

#starship init fish | source
set -x PATH "$PATH:$HOME/.cargo/bin"
set -x PATH "$PATH:$HOME/.local/bin"
set -x PATH "$PATH:$HOME/go/bin"
set -x PATH "$PATH:$HOME/context/tex/texmf-linux-64/bin"

# open zathura to view a pdf file and dettach from the terminal
function v -a pdf
    set -l zathura_history "$HOME/.config/zathura/history.txt"
    set -l abspath (realpath "$pdf")
    set -l now (date +%Y%m%dT%H%M%S)
    echo "$now:$abspath" >>"$zathura_history"
    # Sort entries by timestamp so the files accessed latest are at the top
    sort --unique --reverse --output "$zathura_history" "$zathura_history"
    # Remove double file entries (different timestamp, same file path).
    # This cmd only keeps the first match (=the latest access time of this path)
    sort --unique --reverse --field-separator=: --key=2 --output "$zathura_history" "$zathura_history"
    # Above command removed duplicates, but sorted by pdf path. Sort again by timestamp
    sort --unique --reverse --output "$zathura_history" "$zathura_history"
    # Only keep 10 most recent entries
    head --lines=10 "$zathura_history" | sponge "$zathura_history"
    zathura "$pdf" &>/dev/null &
    disown
end

function pre -a inputfile -d "Preview pdf of the given file with Typst"
    set -l pdffile (path change-extension pdf -- "$inputfile")
    set -l typfile (path change-extension typ -- "$inputfile")
    touch "$pdffile"
    typst compile "$typfile" &>/dev/null &
    v "$pdffile"
    typst watch "$typfile" &>"$typfile.compile.log" &
    helix "$typfile"
end

function mon -a brightness
    # ddcutil setvcp 10 "$brightness" -d 2
    ddcutil setvcp 10 "$brightness" -d 1 &
    echo "$brightness" >~/.config/i3status/dell_brightness
    pkill -USR1 i3status
end

# set due (todo list --due 48 | wc -l)
# set overdue (todo list --due 0 | wc -l)
# echo "You have $due tasks due in the next 48 hours."
# if test "$overdue" -eq 1
#     echo "You have $overdue overdue task."
# else if test "$overdue" -gt 2
#     echo "You have $overdue overdue tasks."
# end

# function syscall_nr
#     cat /usr/src/linux/arch/x86/syscalls/syscall_64.tbl | \
#     awk '$2 != "x32" && $3 == "'$1'" { print $1 }'
# end

# base16 colors
# Base16 Shell
# if status --is-interactive
#     set BASE16_SHELL "$HOME/.config/base16-shell/"
#     source "$BASE16_SHELL/profile_helper.fish"
# end
# base16_materia

# enable vim keybindings. breaks Ctrl+f for autocompletion
# fish_vi_key_bindings
