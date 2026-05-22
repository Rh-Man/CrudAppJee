-- ====================================
-- Script de création de la base de données
-- Application: CrudApp
-- ====================================

-- Création de la base de données
CREATE DATABASE IF NOT EXISTS crudapp 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Utilisation de la base de données
USE crudapp;

-- Suppression de la table si elle existe déjà
DROP TABLE IF EXISTS utilisateurs;

-- Création de la table utilisateurs
CREATE TABLE utilisateurs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    login VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insertion de quelques données de test
INSERT INTO utilisateurs (nom, prenom, login, password) VALUES
('Dupont', 'Jean', 'jdupont', 'password123'),
('Martin', 'Marie', 'mmartin', 'pass456'),
('Bernard', 'Pierre', 'pbernard', 'secret789');

-- Affichage des données insérées
SELECT * FROM utilisateurs;
