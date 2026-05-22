#!/bin/bash

# Script pour démarrer Tomcat

TOMCAT_DIR="/Users/macbook/Desktop/jee/WORKSPACE/apache-tomcat-10.1.55"

echo "🚀 Démarrage de Tomcat..."

# Vérifier si Tomcat est déjà en cours d'exécution
if [ -f "$TOMCAT_DIR/temp/catalina.pid" ]; then
    PID=$(cat "$TOMCAT_DIR/temp/catalina.pid")
    if ps -p $PID > /dev/null 2>&1; then
        echo "⚠️  Tomcat est déjà en cours d'exécution (PID: $PID)"
        echo "Pour l'arrêter, exécutez: ./stop-tomcat.sh"
        exit 1
    fi
fi

# Rendre les scripts exécutables
chmod +x "$TOMCAT_DIR/bin/catalina.sh"
chmod +x "$TOMCAT_DIR/bin/startup.sh"

# Démarrer Tomcat
"$TOMCAT_DIR/bin/catalina.sh" start

echo ""
echo "✅ Tomcat démarré!"
echo ""
echo "🌐 Accédez à votre application:"
echo "   http://localhost:8080/crudapp/list"
echo ""
echo "📊 Manager Tomcat:"
echo "   http://localhost:8080"
echo ""
echo "📝 Logs en temps réel:"
echo "   tail -f $TOMCAT_DIR/logs/catalina.out"
echo ""
echo "🛑 Pour arrêter Tomcat:"
echo "   ./stop-tomcat.sh"
