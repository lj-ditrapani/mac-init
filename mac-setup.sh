/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

brew install \
    pass \
    zsh \
    git \
    curl \
    zip \
    unzip \
    neovim \
    ripgrep \
    fd \
    gnupg \
    pwgen \
    bvi \
    nvm \
    pyenv \
    pinentry-mac \
    zsh-completions \
    docker \
    docker-compose \
    docker-credential-helper \
    colima \
    fontconfig \
    fish \
    fzf \
    bat \
    nushell \
    fnm \
    typst \
    rust-analyzer \

brew install --cask \
    kitty \
    alacritty \
    firefox \
    visual-studio-code \
    nikitabobko/tap/aerospace \
    utm \
    karabiner-elements \
    font-spleen \
    terminus-font \
    font-fira-code-nerd-font \
    font-jetbrains-mono \
    font-jetbrains-mono-nerd-font \
    font-source-code-pro \
    font-dejavu-sans-mono-nerd-font \
    cursor \
    cursor-cli \

chmod go-w "$HOMEBREW_PREFIX/share"

# dotfiles
rm -rf ~/dotfiles
git clone git@github.com:lj-ditrapani/dotfiles.git
cd dotfiles
git checkout -b mac
cd ~
~/dotfiles/link.py
cd ~/dotfiles
git remote set-url origin git@github.com:lj-ditrapani/dotfiles.git
cd ~

which fish | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/fish

fnm env --use-on-cd --shell fish | source
fnm install --lts
npm install -g typescript-language-server
