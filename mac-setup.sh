/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install pass zsh git curl zip unzip neovim ripgrep fd gnupg pwgen bvi nvm pyenv pinentry-mac zsh-completions
brew install --cask kitty firefox visual-studio-code docker-desktop
chmod go-w "$HOMEBREW_PREFIX/share"
chmod -R go-w "$HOMEBREW_PREFIX/share/zsh"
rm -f ~/.zcompdump; compinit
curl -fLo ~/.local/share/nvim/site/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
nvim +PlugInstall +qall
