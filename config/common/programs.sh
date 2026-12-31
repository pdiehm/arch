package zsh zsh-{autosuggestions,completions,syntax-highlighting}
write -a /etc/zsh/zshenv 'ZDOTDIR="$HOME/.config/zsh"'
run chsh --shell /usr/bin/zsh pascal
symlink -u res/zsh .config/zsh

package vim
copy res/vimrc.vim /etc/vimrc

package git git-delta git-lfs
symlink -u res/git.conf .config/git/config

package man-{db,pages}
systemd -m man-db.{service,timer}
upgrade mandb --quiet

package htop
copy -um 444 res/htop.conf .config/htop/htoprc

package tmux
symlink -u res/tmux.conf .config/tmux/tmux.conf

copy -x res/bin/ntfy.sh /usr/local/bin/ntfy
copy -sm 444 ntfy /usr/local/keys/ntfy
