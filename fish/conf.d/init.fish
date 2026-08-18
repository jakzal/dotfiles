contains /usr/local/bin $fish_user_paths; or set -g fish_user_paths "/usr/local/bin" $fish_user_paths
contains /opt/homebrew/bin $fish_user_paths; or set -g fish_user_paths "/opt/homebrew/bin" $fish_user_paths
contains /opt/homebrew/sbin $fish_user_paths; or set -g fish_user_paths "/opt/homebrew/sbin" $fish_user_paths
contains /opt/homebrew/opt/gnu-sed/libexec/gnubin $fish_user_paths; or set -g fish_user_paths "/opt/homebrew/opt/gnu-sed/libexec/gnubin" $fish_user_paths

alias uuid="curl -s -k https://www.uuidgenerator.net/api/version7"
alias phpqa="docker run -it --rm -v (pwd):/project -w /project jakzal/phpqa:alpine"
alias vi=/opt/homebrew/bin/nvim
alias vim=/opt/homebrew/bin/nvim

set -g -x MAVEN_OPTS "-Djansi.force=true" 

set -g -x EDITOR /opt/homebrew/bin/nvim
set -g -x VISUAL /opt/homebrew/bin/nvim

# Kitty shell integration
if set -q KITTY_INSTALLATION_DIR
    source "$KITTY_INSTALLATION_DIR/shell-integration/fish/vendor_conf.d/kitty-shell-integration.fish"
end

# Kitty abbreviations
abbr -a icat "kitty +kitten icat"
abbr -a kssh "kitten ssh"
abbr -a kdiff "kitten diff"
abbr -a ktheme "kitten themes"
abbr -a kclip "kitten clipboard"
abbr -a khints "kitten hints"
abbr -a ktransfer "kitten transfer"
abbr -a kremote "kitten @"

function fish_greeting
    echo "                               _           
  /\/\   __ _  ___  /\ /\_   _| |__   __ _ 
 /    \ / _` |/ __|/ //_/ | | | '_ \ / _` |
/ /\/\ \ (_| | (__/ __ \| |_| | |_) | (_| |
\/    \/\__,_|\___\/  \/ \__,_|_.__/ \__,_|"
    echo (date)
    echo ""
end

