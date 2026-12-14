
PRAGMA foreign_keys = ON;

-- 1. Livreurs
INSERT INTO livreurs (nom, prenom) VALUES
('Rakoto', 'Jean'),
('Rabe', 'Marie'),
('Andria', 'Paul'),
('Rasoa', 'Lina');

-- 2. Motos
INSERT INTO motos (immatriculation) VALUES
('1234 TAA'),
('5678 TBB'),
('9012 TCC'),
('3456 TDD');

-- 3. Depots
INSERT INTO depots (nom) VALUES
('Depot Analakely'),
('Depot Ivandry');

-- 4. Zones
INSERT INTO zones (nom) VALUES
('Analakely'),
('Ivandry'),
('Ankorondrano'),
('Ambohijatovo');

-- 5. Distances (aller-retour en km)
INSERT INTO distances (depot_id, zone_id, distance_km) VALUES
(1, 1, 4),
(1, 2, 16),
(1, 3, 12),
(1, 4, 6),
(2, 1, 16),
(2, 2, 4),
(2, 3, 8),
(2, 4, 18);

-- 6. Parametres de salaire
INSERT INTO parametres_salaire
(moto_id, versement_minimum, taux_superieur, taux_inferieur, date_application)
VALUES
(1, 50000, 0.25, 0.08, '2026-11-01'),
(2, 50000, 0.25, 0.08, '2026-11-01'),
(3, 60000, 0.25, 0.08, '2026-11-01'),
(4, 60000, 0.25, 0.08, '2026-11-01');

-- 7. Tournees de novembre 2026
INSERT INTO tournees
(livreur_id, moto_id, depot_id, zone_id, date_heure_debut,
 date_heure_fin, recette, carburant)
VALUES
(1, 1, 1, 2, '2026-11-02 08:00', '2026-11-02 10:00', 70000, 12000),
(1, 1, 1, 3, '2026-11-02 11:00', '2026-11-02 13:00', 40000, 8000),
(2, 2, 2, 1, '2026-11-02 08:30', '2026-11-02 10:30', 30000, 7000),
(3, 3, 1, 4, '2026-11-03 09:00', '2026-11-03 11:00', 80000, 15000),
(4, 4, 2, 3, '2026-11-03 08:00', '2026-11-03 10:00', 45000, 9000),
(1, 1, 1, 1, '2026-11-04 08:00', '2026-11-04 09:30', 25000, 5000),
(2, 2, 2, 2, '2026-11-04 09:00', '2026-11-04 11:00', 65000, 11000);

-- 8. Tournees de decembre 2026
INSERT INTO tournees
(livreur_id, moto_id, depot_id, zone_id, date_heure_debut,
 date_heure_fin, recette, carburant)
VALUES
(2, 1, 1, 3, '2026-12-02 08:00', '2026-12-02 10:00', 60000, 10000),
(1, 2, 2, 4, '2026-12-02 08:30', '2026-12-02 11:00', 55000, 12000),
(3, 3, 1, 2, '2026-12-03 09:00', '2026-12-03 11:00', 90000, 16000),
(4, 4, 2, 1, '2026-12-03 08:00', '2026-12-03 10:00', 35000, 8000);

-- 9. Periodes de panne
INSERT INTO pannes (moto_id, date_debut, date_fin) VALUES
(1, '2026-11-15', '2026-11-18'),
(2, '2026-11-28', '2026-12-03'),
(3, '2026-12-10', '2026-12-12');

-- 10. Modification des taux a partir de decembre
-- Les anciens parametres de novembre sont conserves.
INSERT INTO parametres_salaire
(moto_id, versement_minimum, taux_superieur, taux_inferieur, date_application)
VALUES
(1, 50000, 0.30, 0.10, '2026-12-01'),
(2, 50000, 0.30, 0.10, '2026-12-01'),
(3, 60000, 0.30, 0.10, '2026-12-01'),
(4, 60000, 0.30, 0.10, '2026-12-01');
