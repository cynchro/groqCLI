#!/bin/bash
set -e

echo "🚀 Instalando Groq Builder..."

# Verificar Python
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 no encontrado. Instálalo primero."
    exit 1
fi

# Verificar pip
if ! command -v pip3 &> /dev/null; then
    echo "❌ pip3 no encontrado. Instálalo primero."
    exit 1
fi

# Crear entorno virtual (opcional)
if [[ "$1" == "--venv" ]]; then
    echo "📦 Creando entorno virtual..."
    python3 -m venv venv
    source venv/bin/activate
fi

# Instalar dependencias
echo "📥 Instalando dependencias..."
pip3 install --upgrade pip
pip3 install -e .

# Crear directorio de configuración
mkdir -p ~/.config/groq

echo ""
echo "✅ Groq Builder instalado correctamente!"
echo ""
echo "Para configurar tu API key:"
echo "  groq config --set-key tu_api_key_aqui"
echo ""
echo "Para generar un proyecto:"
echo "  groq build \"crea una API REST con FastAPI\""
echo ""
echo "Para iniciar el REPL interactivo:"
echo "  groq repl"