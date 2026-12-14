
-- ============================================
-- PROJET : GESTION DE LIVRAISON A MOTO
-- FICHIER : insert_data.sql
-- ============================================

USE coop_livraison;

-- 1. INSERTION DES MOTOS

INSERT INTO moto (id_moto, immatriculation, marque, modele)
VALUES
(1, '1234 TBA', 'Honda', 'Wave'),
(2, '2345 TBB', 'Yamaha', 'Crypton'),
(3, '3456 TBC', 'Honda', 'Click'),
(4, '4567 TBD', 'Suzuki', 'Address');


-- 2. INSERTION DES LIVREURS

INSERT INTO livreur (id_livreur, nom, prenom, telephone)
VALUES
(1, 'Rakoto', 'Jean', '0341111111'),
(2, 'Rabe', 'Paul', '0342222222'),
(3, 'Rasoa', 'Marie', '0343333333'),
(4, 'Andria', 'Luc', '0344444444');


-- 3. INSERTION DES DEPOTS

INSERT INTO depot (id_depot, nom, adresse)
VALUES
(1, 'Depot Analakely', 'Analakely, Antananarivo'),
(2, 'Depot Ivato', 'Ivato, Antananarivo');


-- 4. INSERTION DES ZONES

INSERT INTO zone (id_zone, nom)
VALUES
(1, 'Analakely'),
(2, 'Ivandry'),
(3, 'Ankorondrano'),
(4, 'Ambohijatovo');


-- 5. INSERTION DES DISTANCES

INSERT INTO distance (id_depot, id_zone, distance_km)
VALUES
(1, 1, 2.00),
(1, 2, 7.00),
(1, 3, 5.00),
(1, 4, 3.00),
(2, 1, 12.00),
(2, 2, 8.00),
(2, 3, 10.00),
(2, 4, 14.00);


-- 6. INSERTION DES TOURNEES
-- Les donnees couvrent octobre et novembre 2026.
-- Le livreur 1 utilise deux motos a des jours differents.

INSERT INTO tournee (
    id_tournee,
    date_heure_debut,
    date_heure_fin,
    recette,
    carburant,
    id_moto,
    id_livreur,
    id_depot,
    id_zone
)
VALUES
-- OCTOBRE 2026 : 05 octobre

(1, '2026-10-05 08:00:00', '2026-10-05 09:30:00',
 50000, 10000, 1, 1, 1, 2),

(2, '2026-10-05 10:00:00', '2026-10-05 11:00:00',
 40000, 8000, 2, 2, 1, 3),

(3, '2026-10-05 13:00:00', '2026-10-05 14:00:00',
 30000, 7000, 3, 3, 2, 1),

-- OCTOBRE 2026 : 06 octobre

(4, '2026-10-06 08:00:00', '2026-10-06 09:00:00',
 60000, 12000, 2, 1, 1, 1),

(5, '2026-10-06 10:00:00', '2026-10-06 11:30:00',
 25000, 6000, 4, 4, 2, 2),

-- NOVEMBRE 2026 : 05 novembre

(6, '2026-11-05 08:00:00', '2026-11-05 09:00:00',
 45000, 9000, 1, 2, 1, 4),

(7, '2026-11-05 10:00:00', '2026-11-05 11:00:00',
 55000, 11000, 3, 3, 2, 3),

-- NOVEMBRE 2026 : 06 novembre

(8, '2026-11-06 08:00:00', '2026-11-06 09:30:00',
 70000, 15000, 4, 4, 1, 2),

(9, '2026-11-06 10:00:00', '2026-11-06 11:00:00',
 35000, 8000, 2, 1, 2, 1),

(10, '2026-11-06 13:00:00', '2026-11-06 14:00:00',
 40000, 9000, 1, 2, 1, 3);


-- 7. INSERTION DES PANNES
-- Une panne commence en octobre et se termine en novembre.

INSERT INTO panne (
    id_panne,
    date_debut,
    date_fin,
    id_moto
)
VALUES
(1, '2026-10-28', '2026-11-03', 1),
(2, '2026-11-10', '2026-11-12', 3);


-- 8. INSERTION DES PARAMETRES DE SALAIRE

INSERT INTO param_salaire (
    id_param,
    id_moto,
    versement_minimum,
    taux_superieur,
    taux_inferieur,
    date_application
)
VALUES
(1, 1, 30000, 25.00, 8.00, '2026-10-01'),
(2, 2, 30000, 25.00, 8.00, '2026-10-01'),
(3, 3, 35000, 25.00, 8.00, '2026-10-01'),
(4, 4, 30000, 25.00, 8.00, '2026-10-01'),

-- Nouveau parametre pour la moto 1 en novembre.
-- L'ancien parametre reste conserve.

(5, 1, 35000, 25.00, 8.00, '2026-11-01');


-- FIN DU SCRIPT
