#!/bin/bash

# Script pour arrêter Tomcat

TOMCAT_DIR="/Users/macbook/Desktop/jee/WORKSPACE/apache-tomcat-10.1.55"

echo "🛑 Arrêt de Tomcat..."

# Rendre le script exécutable
chmod +x "$TOMCAT_DIR/bin/shutdown.sh"

# Arrêter Tomcat
"$TOMCAT_DIR/bin/catalina.sh" stop

echo "✅ Tomcat arrêté!"
