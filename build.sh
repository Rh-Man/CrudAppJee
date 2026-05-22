#!/bin/bash

# Script de compilation et déploiement pour crudapp

echo "🔨 Compilation du projet crudapp..."

# Variables
PROJECT_DIR="/Users/macbook/Desktop/jee/WORKSPACE/crudapp"
TOMCAT_DIR="/Users/macbook/Desktop/jee/WORKSPACE/apache-tomcat-10.1.55"
BUILD_DIR="$PROJECT_DIR/build/classes"
WEBAPP_DIR="$PROJECT_DIR/src/main/webapp"
LIB_DIR="$WEBAPP_DIR/WEB-INF/lib"
TOMCAT_LIB="$TOMCAT_DIR/lib"

# Créer le répertoire de build
mkdir -p "$BUILD_DIR"

# Compiler les fichiers Java
echo "📦 Compilation des classes Java..."
javac -d "$BUILD_DIR" \
  -cp "$LIB_DIR/*:$TOMCAT_LIB/servlet-api.jar:$TOMCAT_LIB/jsp-api.jar" \
  $(find "$PROJECT_DIR/src/main/java" -name "*.java")

if [ $? -eq 0 ]; then
    echo "✅ Compilation réussie!"
    
    # Copier les fichiers de ressources
    echo "📋 Copie des ressources..."
    cp "$PROJECT_DIR/src/main/java/db.properties" "$BUILD_DIR/"
    
    # Créer le répertoire de déploiement dans Tomcat
    DEPLOY_DIR="$TOMCAT_DIR/webapps/crudapp"
    echo "🚀 Déploiement vers Tomcat..."
    
    # Supprimer l'ancien déploiement
    rm -rf "$DEPLOY_DIR"
    
    # Créer la structure
    mkdir -p "$DEPLOY_DIR/WEB-INF/classes"
    mkdir -p "$DEPLOY_DIR/WEB-INF/lib"
    
    # Copier les classes compilées
    cp -r "$BUILD_DIR"/* "$DEPLOY_DIR/WEB-INF/classes/"
    
    # Copier les bibliothèques
    cp "$LIB_DIR"/*.jar "$DEPLOY_DIR/WEB-INF/lib/"
    
    # Copier les fichiers web (JSP, CSS, etc.)
    cp -r "$WEBAPP_DIR"/* "$DEPLOY_DIR/"
    
    echo "✅ Déploiement terminé!"
    echo ""
    echo "🌐 Application déployée à: http://localhost:8080/crudapp"
    echo ""
    echo "Pour démarrer Tomcat, exécutez:"
    echo "  ./start-tomcat.sh"
else
    echo "❌ Erreur de compilation!"
    exit 1
fi
