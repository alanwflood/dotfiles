set -Ux PAGER less
set -Ux EDITOR nvim
set -Ux VISUAL nvim
set -x LANG en_UK.UTF-8

set -Ux CLAUDE_CODE_SSE_PORT 12345
set -Ux ENABLE_IDE_INTEGRATION true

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

        set -gx ANDROID_HOME $HOME/Library/Android/sdk
        set -gx PATH $PATH $ANDROID_HOME/emulator
        set -gx PATH $PATH $ANDROID_HOME/tools
        set -gx PATH $PATH $ANDROID_HOME/tools/bin
        set -gx PATH $PATH $ANDROID_HOME/platform-tools
        set -U fish_user_paths /opt/homebrew/bin $fish_user_paths
    case Linux
        set -Ux BROWSER /usr/bin/firefox-developer-edition
        source /usr/share/chruby/chruby.fish
        source /usr/share/chruby/auto.fish

        source $HOME/.config/fish/aliases.linux.fish

        # Setup Global NPM packages
        set PATH "$HOME/.local/npm-global/bin:$PATH"
        set -Ux npm_config_prefix $HOME/.local/npm-global
end

if type -q zoxide
    zoxide init fish | source
end

# If fisher doesn't exist install it
if not functions -q fisher
    set -q XDG_CONFIG_HOME; or set XDG_CONFIG_HOME $HOME/.config
    curl https://git.io/fisher --create-dirs -sLo $XDG_CONFIG_HOME/fish/functions/fisher.fish
    fish -c fisher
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
    mise activate fish | source
    atuin init fish | source
    starship init fish | source
end
