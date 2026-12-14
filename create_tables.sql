
-- ============================================
-- PROJET : GESTION DE LIVRAISON A MOTO
-- BASE DE DONNEES : coop_livraison
-- SGBD : MySQL / MariaDB
-- ============================================

-- 1. CREATION DE LA BASE DE DONNEES

CREATE DATABASE IF NOT EXISTS coop_livraison
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE coop_livraison;


-- 2. TABLE MOTO

CREATE TABLE moto (
    id_moto INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    marque VARCHAR(50),
    modele VARCHAR(50)
) ENGINE=InnoDB;


-- 3. TABLE LIVREUR

CREATE TABLE livreur (
    id_livreur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    telephone VARCHAR(20)
) ENGINE=InnoDB;


-- 4. TABLE DEPOT

CREATE TABLE depot (
    id_depot INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    adresse VARCHAR(255)
) ENGINE=InnoDB;


-- 5. TABLE ZONE

CREATE TABLE zone (
    id_zone INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;


-- 6. TABLE DISTANCE

CREATE TABLE distance (
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    distance_km DECIMAL(8,2) NOT NULL,

    PRIMARY KEY (id_depot, id_zone),

    CONSTRAINT fk_distance_depot
        FOREIGN KEY (id_depot)
        REFERENCES depot(id_depot),

    CONSTRAINT fk_distance_zone
        FOREIGN KEY (id_zone)
        REFERENCES zone(id_zone),

    CONSTRAINT chk_distance
        CHECK (distance_km > 0)
) ENGINE=InnoDB;


-- 7. TABLE TOURNEE

CREATE TABLE tournee (
    id_tournee INT AUTO_INCREMENT PRIMARY KEY,

    date_heure_debut DATETIME NOT NULL,
    date_heure_fin DATETIME NOT NULL,

    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0,

    id_moto INT NOT NULL,
    id_livreur INT NOT NULL,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,

    CONSTRAINT fk_tournee_moto
        FOREIGN KEY (id_moto)
        REFERENCES moto(id_moto),

    CONSTRAINT fk_tournee_livreur
        FOREIGN KEY (id_livreur)
        REFERENCES livreur(id_livreur),

    CONSTRAINT fk_tournee_distance
        FOREIGN KEY (id_depot, id_zone)
        REFERENCES distance(id_depot, id_zone),

    CONSTRAINT chk_tournee_dates
        CHECK (date_heure_fin > date_heure_debut),

    CONSTRAINT chk_tournee_recette
        CHECK (recette >= 0),

    CONSTRAINT chk_tournee_carburant
        CHECK (carburant >= 0),

    INDEX idx_tournee_debut (date_heure_debut),
    INDEX idx_tournee_moto (id_moto),
    INDEX idx_tournee_livreur (id_livreur)
) ENGINE=InnoDB;


-- 8. TABLE PANNE

CREATE TABLE panne (
    id_panne INT AUTO_INCREMENT PRIMARY KEY,

    date_debut DATE NOT NULL,
    date_fin DATE DEFAULT NULL,

    id_moto INT NOT NULL,

    CONSTRAINT fk_panne_moto
        FOREIGN KEY (id_moto)
        REFERENCES moto(id_moto),

    CONSTRAINT chk_panne_dates
        CHECK (date_fin IS NULL OR date_fin >= date_debut)
) ENGINE=InnoDB;


-- 9. TABLE PARAM_SALAIRE

CREATE TABLE param_salaire (
    id_param INT AUTO_INCREMENT PRIMARY KEY,

    id_moto INT NOT NULL,

    versement_minimum DECIMAL(12,2) NOT NULL,

    taux_superieur DECIMAL(5,2) NOT NULL DEFAULT 25.00,
    taux_inferieur DECIMAL(5,2) NOT NULL DEFAULT 8.00,

    date_application DATE NOT NULL,

    CONSTRAINT fk_param_moto
        FOREIGN KEY (id_moto)
        REFERENCES moto(id_moto),

    CONSTRAINT uq_param_moto_date
        UNIQUE (id_moto, date_application),

    CONSTRAINT chk_param_minimum
        CHECK (versement_minimum >= 0),

    CONSTRAINT chk_param_taux
        CHECK (
            taux_superieur BETWEEN 0 AND 100
            AND taux_inferieur BETWEEN 0 AND 100
        )
) ENGINE=InnoDB;


-- FIN DU SCRIPT
