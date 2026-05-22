#!/bin/bash

# Script complet: Build + Deploy + Start

echo "🔄 Build, Deploy et Start de l'application..."
echo ""

# 1. Build
./build.sh

if [ $? -eq 0 ]; then
    echo ""
    # 2. Redémarrer Tomcat si déjà en cours
    TOMCAT_DIR="/Users/macbook/Desktop/jee/WORKSPACE/apache-tomcat-10.1.55"
    if [ -f "$TOMCAT_DIR/temp/catalina.pid" ]; then
        PID=$(cat "$TOMCAT_DIR/temp/catalina.pid")
        if ps -p $PID > /dev/null 2>&1; then
            echo "🔄 Redémarrage de Tomcat..."
            ./stop-tomcat.sh
            sleep 2
        fi
    fi
    
    # 3. Start
    ./start-tomcat.sh
else
    echo "❌ Le build a échoué. Déploiement annulé."
    exit 1
fi
