#!/bin/bash
set -e

echo "🚀 Iniciando restauración de configuración de terminal..."

# 1. Instalar Homebrew si no está presente
if ! command -v brew &> /dev/null; then
    echo "📦 Instalando Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# 2. Instalar dependencias con Brew
echo "📦 Instalando dependencias (eza, starship, zsh-autosuggestions)..."
brew install eza starship zsh-autosuggestions

# 3. Crear carpetas de configuración
mkdir -p ~/.config/ghostty ~/.config/eza

# 4. Crear enlaces simbólicos (Symlinks)
echo "🔗 Creando enlaces simbólicos..."
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

ln -sf "$DOTFILES_DIR/zshrc" ~/.zshrc
ln -sf "$DOTFILES_DIR/ghostty/config" ~/.config/ghostty/config
ln -sf "$DOTFILES_DIR/eza/theme.yml" ~/.config/eza/theme.yml
ln -sf "$DOTFILES_DIR/starship.toml" ~/.config/starship.toml

echo "✨ ¡Configuración restaurada con éxito! Abre una nueva ventana en Ghostty o ejecuta: source ~/.zshrc"
