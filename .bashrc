#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# ble.sh: colores y sugerencias al escribir (colores en ~/.blerc)
[ -f "$HOME/.local/share/blesh/ble.sh" ] && source "$HOME/.local/share/blesh/ble.sh" --noattach

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '


# =========================
# MODERN CLI TOOLS
# =========================

# lsd reemplaza ls
alias ls='lsd'
alias ll='lsd -lah'
alias la='lsd -a'
alias l='lsd -l'

# bat reemplaza cat
alias cat='bat --paging=never'

# Mostrar información del sistema al abrir una terminal interactiva
if [[ $- == *i* ]]; then
    fastfetch
fi
# Starship prompt
eval "$(starship init bash)"

# Rust
export PATH="$HOME/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# NVM (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

# zoxide: saltar a carpetas con "z nombre" (y "zi" para elegir de una lista)
eval "$(zoxide init bash)"

# ble.sh: activar (debe ser la última línea)
[[ ! ${BLE_VERSION-} ]] || ble-attach
