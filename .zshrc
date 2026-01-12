# =========================
# Basic Zsh configuration
# =========================

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"

# =========================
# Plugins
# =========================
plugins=(
  git
  zsh-autosuggestions
)

source $ZSH/oh-my-zsh.sh

# =========================
# Locale & environment
# =========================

export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

# History settings
HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY

# =========================
# Prompt & appearance
# =========================

autoload -Uz compinit
compinit

autoload -U colors && colors

# =========================
# Plugin sources (from ports)
# =========================

if [ -f /usr/local/share/zsh-navigation-tools/zsh-navigation-tools.plugin.zsh ]; then
  source /usr/local/share/zsh-navigation-tools/zsh-navigation-tools.plugin.zsh
fi

if [ -f /usr/local/share/zsh-you-should-use/you-should-use.plugin.zsh ]; then
  source /usr/local/share/zsh-you-should-use/you-should-use.plugin.zsh
fi

if [ -f /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  source /usr/local/share/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

# =========================
# Syntax highlighting (LAST)
# =========================

if [ -f /usr/local/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting-plugin.zsh ]; then
  source /usr/local/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting-plugin.zsh
fi

# =========================
# Aliases
# =========================

alias ll='ls -lah'
alias la='ls -A'
alias l='ls -CF'

alias ..='cd ..'
alias ...='cd ../../'

alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# =========================
# PATH & Environment Setup
# =========================

# Remove duplicate entries from PATH
typeset -U path

# Add user binaries to PATH
export PATH="$HOME/.cargo/bin:$HOME/.local/bin:$PATH"

# ccache configuration (optional, can be disabled for Firefox builds)
export CCACHE_DIR=/var/cache/ccache

# =========================
# NVIDIA prime offload helper
# =========================

prime-run() {
    __NV_PRIME_RENDER_OFFLOAD=1 \
    __GLX_VENDOR_LIBRARY_NAME=nvidia \
    __GL_YIELD="usleep" \
    "$@"
}

# =========================
# Firefox/Browser Build Environment
# =========================

# Default libclang path for bindgen
export LIBCLANG_PATH=/usr/local/llvm20/lib

# Firefox build environment with LLVM version support
firefox-env() {
    local llvm_version="${1:-20}"
    local llvm_path="/usr/local/llvm${llvm_version}"
    
    if [ ! -d "$llvm_path" ]; then
        echo "Error: LLVM $llvm_version not found at $llvm_path"
        return 1
    fi
    
    # Remove ccache from PATH to avoid bindgen issues
    export PATH=$(echo "$PATH" | tr ':' '\n' | grep -v ccache | awk '!seen[$0]++' | tr '\n' ':' | sed 's/:$//')
    
    # Add LLVM to PATH
    export PATH="${llvm_path}/bin:$PATH"
    
    # Set compilers
    export CC="${llvm_path}/bin/clang"
    export CXX="${llvm_path}/bin/clang++"
    
    # Set library paths
    export LD_LIBRARY_PATH="${llvm_path}/lib"
    export LIBCLANG_PATH="${llvm_path}/lib"
    
    # Disable ccache
    export CCACHE_DISABLE=1
    
    # Rust environment
    export RUSTUP_TOOLCHAIN=stable
    
    echo "==> Firefox build environment loaded"
    echo "    LLVM version: $llvm_version"
    echo "    CC: $CC"
    echo "    CXX: $CXX"
    echo "    LIBCLANG_PATH: $LIBCLANG_PATH"
    echo "    ccache: DISABLED"
}

# Zen Browser build environment (alias)
zen-env() {
    firefox-env "$@"
}

# Reset build environment to defaults
build-env-reset() {
    unset CC CXX LD_LIBRARY_PATH CCACHE_DISABLE RUSTUP_TOOLCHAIN
    export LIBCLANG_PATH=/usr/local/llvm20/lib
    export PATH="$HOME/.cargo/bin:$HOME/.local/bin:$PATH"
    echo "Build environment reset to defaults"
}




# =========================
# End of ~/.zshrc
# =========================

