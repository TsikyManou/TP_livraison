
PRAGMA foreign_keys = ON;

-- 1. Table des livreurs
CREATE TABLE IF NOT EXISTS livreurs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL,
    prenom TEXT NOT NULL
);

-- 2. Table des motos
CREATE TABLE IF NOT EXISTS motos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    immatriculation TEXT NOT NULL UNIQUE
);

-- 3. Table des dépôts
CREATE TABLE IF NOT EXISTS depots (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL UNIQUE
);

-- 4. Table des zones de livraison
CREATE TABLE IF NOT EXISTS zones (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom TEXT NOT NULL UNIQUE
);

-- 5. Distance entre un dépôt et une zone
CREATE TABLE IF NOT EXISTS distances (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    depot_id INTEGER NOT NULL,
    zone_id INTEGER NOT NULL,
    distance_km REAL NOT NULL CHECK (distance_km >= 0),

    FOREIGN KEY (depot_id) REFERENCES depots(id),
    FOREIGN KEY (zone_id) REFERENCES zones(id),
    UNIQUE (depot_id, zone_id)
);

-- 6. Table des tournées
CREATE TABLE IF NOT EXISTS tournees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    livreur_id INTEGER NOT NULL,
    moto_id INTEGER NOT NULL,
    depot_id INTEGER NOT NULL,
    zone_id INTEGER NOT NULL,
    date_heure_debut TEXT NOT NULL,
    date_heure_fin TEXT NOT NULL,
    recette REAL NOT NULL CHECK (recette >= 0),
    carburant REAL NOT NULL CHECK (carburant >= 0),

    FOREIGN KEY (livreur_id) REFERENCES livreurs(id),
    FOREIGN KEY (moto_id) REFERENCES motos(id),
    FOREIGN KEY (depot_id, zone_id)
        REFERENCES distances(depot_id, zone_id),

    CHECK (date_heure_fin > date_heure_debut)
);

-- 7. Table des pannes
CREATE TABLE IF NOT EXISTS pannes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    moto_id INTEGER NOT NULL,
    date_debut TEXT NOT NULL,
    date_fin TEXT,

    FOREIGN KEY (moto_id) REFERENCES motos(id),
    CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

-- 8. Paramètres de salaire historisés par moto
CREATE TABLE IF NOT EXISTS parametres_salaire (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    moto_id INTEGER NOT NULL,
    versement_minimum REAL NOT NULL CHECK (versement_minimum >= 0),
    taux_superieur REAL NOT NULL,
    taux_inferieur REAL NOT NULL,
    date_application TEXT NOT NULL,

    FOREIGN KEY (moto_id) REFERENCES motos(id),
    CHECK (taux_superieur >= 0 AND taux_superieur <= 1),
    CHECK (taux_inferieur >= 0 AND taux_inferieur <= 1),
    UNIQUE (moto_id, date_application)
);
