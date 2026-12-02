alias reload="exec fish"

# Alias the date command
alias tnow='date "+%T %d-%m-%Y"'
alias tnowtime='date "+%T"'
alias tnowdate='date "+%d-%m-%Y"'

# jj
abbr -a js 'jj st'
abbr -a jl 'jj log'
abbr -a jd 'jj diff'
abbr -a jn 'jj new'
abbr -a jdm 'jj describe -m'
abbr -a jf 'jj git fetch'
abbr -a jp 'jj git push'

# time savers
alias h="history"
alias j="jobs"
alias be="bundle exec"

#Progressive verbose by default mkdir
alias mkdir="mkdir -pv"

# List all files colorized in long format
alias l="ls -lF"

# List all files colorized in long format, including dot files
alias la="ls -laF"

# go to project root
alias root='cd (jj root)'

# Stopwatch
alias timer='echo "Timer started. Stop with Ctrl-D." && date && time cat && date'

# Weather me this
function wth
    curl "wttr.in/$argv?m" # m = metric: °C and km/h
end

# Weather me that
function wth2
    curl "v2.wttr.in/$argv?m" # m = metric: °C and km/h
end

alias moon="curl wttr.in/moon"

function cheat
    curl "cheat.sh/$argv"
end

# QR code in the terminal, generated locally: qr https://example.com
function qr
    qrencode -t ansiutf8 -- "$argv"
end

# Dictionary definition: define serendipity
function define
    curl "dict://dict.org/d:$argv[1]"
end

alias ipinfo='curl ipinfo.io'

alias btc="curl eur.rate.sx/btc@10d"

alias myip='curl ifconfig.io'

alias calc='bc -l'

function mkdir-cd
    mkdir $argv && cd $argv
end
abbr -a mc mkdir-cd

abbr -a zz zellij

abbr -a wmx workmux
