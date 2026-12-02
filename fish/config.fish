set -gx PAGER less
set -gx EDITOR nvim
set -gx VISUAL nvim
set -x LANG en_GB.UTF-8

set -gx CLAUDE_CODE_SSE_PORT 12345
set -gx ENABLE_IDE_INTEGRATION true

# Source General Aliases
source $HOME/.config/fish/aliases.shared.fish
test -f $HOME/.config/fish/aliases.gong.fish; and source $HOME/.config/fish/aliases.gong.fish

function fish_greeting
    if type -q fortune
        and type -q lolcat
        fortune -s | lolcat
    end
end

# Per OS Setup
switch (uname)
    case Darwin # OSX
        source $HOME/.config/fish/aliases.mac.fish
        fish_add_path /opt/homebrew/bin
    case Linux
        set -gx BROWSER /usr/bin/firefox-developer-edition
        source $HOME/.config/fish/aliases.linux.fish
end

if type -q zoxide
    zoxide init fish | source
end

# tabtab source for packages
# uninstall by removing these lines
[ -f ~/.config/tabtab/fish/__tabtab.fish ]; and . ~/.config/tabtab/fish/__tabtab.fish; or true

# Add workmux completions
if type -q workmux
    workmux completions fish | source
end

# uv
fish_add_path $HOME/.local/bin

if status is-interactive
    type -q mise; and mise activate fish | source
    type -q atuin; and atuin init fish | source
    type -q starship; and starship init fish | source
end
