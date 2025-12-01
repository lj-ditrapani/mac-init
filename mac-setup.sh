/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install pass zsh git curl zip unzip neovim ripgrep fd gnupg pwgen \
    bvi nvm pyenv pinentry-mac zsh-completions docker docker-compose \
    docker-credential-helper colima fontconfig \
    fish helix fzf bat nushell fnm typst rust-analyzer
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
    font-dejavu-sans-mono-nerd-font
mkdir ~/.nvm
chmod go-w "$HOMEBREW_PREFIX/share"
chmod -R go-w "$HOMEBREW_PREFIX/share/zsh"
rm -f ~/.zcompdump; compinit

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

curl -fLo ~/.local/share/nvim/site/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
nvim +PlugInstall +qall

fnm env --use-on-cd --shell fish | source
fnm install --lts
npm install -g typescript-language-server
