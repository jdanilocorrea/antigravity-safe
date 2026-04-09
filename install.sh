#!/bin/bash
set -e
echo "🐧⚡ Iniciando deploy do ArchOps: Antigravity Safe..."

# Diretório base do repositório
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Garante que as pastas do usuário existem
mkdir -p ~/.local/bin ~/.config ~/.local/share/applications

# 2. Cria links simbólicos
ln -sf "$REPO_DIR/bin/antigravity-safe" ~/.local/bin/antigravity-safe
ln -sf "$REPO_DIR/config/antigravity-flags.conf" ~/.config/antigravity-flags.conf
echo "✅ Symlinks criados com sucesso."

# 3. Patch do atalho .desktop (Menu do Hyprland/Rofi)
if [ -f /usr/share/applications/antigravity.desktop ]; then
    cp /usr/share/applications/antigravity.desktop ~/.local/share/applications/
    sed -i "s|^Exec=.*|Exec=$HOME/.local/bin/antigravity-safe %U|g" ~/.local/share/applications/antigravity.desktop
    update-desktop-database ~/.local/share/applications/
    echo "✅ Desktop entry blindado com sucesso."
else
    echo "⚠️  Atalho original não encontrado. A IDE está instalada via AUR?"
fi

echo "🚀 Ambiente pronto! Você já pode codar."
