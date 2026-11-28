SNAP="./snapshots/$(date +%Y-%m-%d_%H-%M-%S)"
mkdir -p "$SNAP"

{
    echo "======================================"
    echo " OMARCHY PLUGIN & PACKAGE SNAPSHOT"
    echo " Date: $(date)"
    echo " Host: $(hostname)"
    echo "======================================"

    echo
    echo "===== SYSTEM ====="
    uname -a
    cat /etc/os-release

    echo
    echo "===== HYPRLAND ====="
    hyprctl version
    hyprctl plugin list 2>&1
    hyprctl configerrors 2>&1

    echo
    echo "===== ZSH / OH MY ZSH ====="
    grep -n -A15 'plugins=(' ~/.zshrc
    ls -la ~/.oh-my-zsh/custom/plugins/ 2>/dev/null

    echo
    echo "===== NEOVIM / LAZY.NVIM ====="
    if [ -f ~/.config/nvim/lazy-lock.json ]; then
        cat ~/.config/nvim/lazy-lock.json
    fi
    find ~/.config/nvim/lua -maxdepth 3 -type f 2>/dev/null

    echo
    echo "===== TMUX ====="
    grep -nE 'plugin|run.*tpm' ~/.tmux.conf 2>/dev/null

    echo
    echo "===== KITTY ====="
    find ~/.config/kitty -maxdepth 2 -type f 2>/dev/null

    echo
    echo "===== INSTALLED EXPLICIT PACKAGES ====="
    pacman -Qqe

    echo
    echo "===== AUR / FOREIGN PACKAGES ====="
    pacman -Qqm

    echo
    echo "===== OMARCHY CONFIG FILES ====="
    find ~/.config/hypr ~/.config/omarchy ~/.config/zsh \
        -maxdepth 3 -type f 2>/dev/null

} > "$SNAP/inventory.txt"

echo "Snapshot saved to: $SNAP"
