#!/bin/bash

# --- Configuración del script ---
set -euo pipefail  # Salir en caso de error, variables no definidas, y fallos en pipes

# --- Función de limpieza en caso de error ---
cleanup() {
    echo "❌ Error durante la instalación. Limpiando..."
    exit 1
}

trap cleanup ERR

# --- Mensaje de bienvenida ---
echo "🚀 Iniciando el instalador oficial de Nix (multi-usuario)..."
echo "Este script instalará Nix en tu sistema y habilitará los flakes."
echo "Se te pedirá tu contraseña de administrador para proceder."
echo "Detectando tu sistema operativo..."

# --- Verificación de permisos de administrador ---
if [[ $EUID -eq 0 ]]; then
    echo "❌ Error: No ejecutes este script como root. Usa tu usuario normal."
    exit 1
fi

# --- Verificación de curl ---
if ! command -v curl &> /dev/null; then
    echo "❌ Error: curl no está instalado. Por favor, instálalo primero."
    echo ""
    echo "📦 Formas de instalar curl:"
    echo ""
    if [[ "$OS_NAME" == "Darwin" ]]; then
        echo "   macOS:"
        echo "   - Con Homebrew: brew install curl"
        echo "   - Con MacPorts: sudo port install curl"
        echo "   - Descarga directa: https://curl.se/download.html"
    elif [[ "$OS_NAME" == "Linux" ]]; then
        echo "   Linux:"
        echo "   - Ubuntu/Debian: sudo apt update && sudo apt install curl"
        echo "   - CentOS/RHEL/Fedora: sudo yum install curl (o sudo dnf install curl)"
        echo "   - Arch Linux: sudo pacman -S curl"
        echo "   - Alpine: apk add curl"
    fi
    echo ""
    echo "   💡 curl suele venir preinstalado en la mayoría de sistemas modernos."
    echo "   Si no lo tienes, usa uno de los comandos anteriores según tu distribución."
    exit 1
fi

# --- Detección del sistema operativo ---
OS_NAME=$(uname -s)
if [[ "$OS_NAME" == "Linux" ]]; then
    INSTALL_COMMAND="sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install) --daemon"
    echo "✅ Sistema detectado: Linux (usando la instalación con daemon)."
elif [[ "$OS_NAME" == "Darwin" ]]; then
    INSTALL_COMMAND="sh <(curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install)"
    echo "✅ Sistema detectado: macOS (usando la instalación estándar)."
else
    echo "❌ Error: Este script solo funciona en Linux y macOS."
    exit 1
fi

# --- Verificación de Nix ---
if command -v nix &> /dev/null; then
    echo "✅ Nix ya está instalado. Omitiendo el paso de instalación."
else
    echo "---"
    echo "🌐 Descargando e instalando Nix. Por favor, ingresa tu contraseña si se te solicita."
    eval $INSTALL_COMMAND
    if [ $? -ne 0 ]; then
        echo "❌ La instalación de Nix falló. Revisa el error y vuelve a intentarlo."
        exit 1
    fi
fi

# --- Verificación de Nix Flakes ---
# Este comando comprueba si el archivo de configuración tiene la línea de flakes.
if grep -q "extra-experimental-features = nix-command flakes" /etc/nix/nix.conf 2> /dev/null; then
    echo "✅ Los flakes de Nix ya están habilitados. Omitiendo el paso de configuración."
else
    echo "---"
    echo "🛠️ Habilitando los flakes y el nuevo CLI de Nix..."
    sudo mkdir -p /etc/nix
    echo "extra-experimental-features = nix-command flakes" | sudo tee -a /etc/nix/nix.conf > /dev/null
    echo "✅ Flakes habilitados correctamente."
fi

echo "---"
echo "🎉 ¡La instalación y configuración de Nix están completas!"
echo ""
echo "--- Pasos finales ---"
echo "1. Por favor, **cierra y vuelve a abrir tu terminal** o ejecuta: source /etc/profile"
echo "2. Verifica la instalación ejecutando: nix --version"
echo "3. Verifica los flakes ejecutando: nix flake --version"
echo "4. Ya puedes empezar a usar tus flakes con: nix develop"

exit 0