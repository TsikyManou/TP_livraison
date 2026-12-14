
-- 1. Liste journaliere des motos et livreurs
SELECT
    DATE(t.date_heure_debut) AS jour,
    m.immatriculation AS moto,
    l.nom || ' ' || l.prenom AS livreur,
    SUM(d.distance_km) AS kilometres,
    SUM(t.recette) AS recettes,
    SUM(t.carburant) AS carburant
FROM tournees t
JOIN motos m ON t.moto_id = m.id
JOIN livreurs l ON t.livreur_id = l.id
JOIN distances d
    ON t.depot_id = d.depot_id AND t.zone_id = d.zone_id
GROUP BY jour, m.id, l.id
ORDER BY jour, moto;

-- 2. Benefice total par moto
SELECT
    m.immatriculation AS moto,
    SUM(t.recette) AS recettes,
    SUM(t.carburant) AS carburant,
    SUM(t.recette - t.carburant) AS benefice
FROM tournees t
JOIN motos m ON t.moto_id = m.id
GROUP BY m.id
ORDER BY benefice DESC;

-- 3. Benefice total par jour
SELECT
    DATE(date_heure_debut) AS jour,
    SUM(recette) AS recettes,
    SUM(carburant) AS carburant,
    SUM(recette - carburant) AS benefice
FROM tournees
GROUP BY DATE(date_heure_debut)
ORDER BY jour;

-- 4. Tournee la plus rentable par jour
SELECT
    DATE(date_heure_debut) AS jour,
    id AS tournee,
    recette - carburant AS benefice
FROM tournees t
WHERE recette - carburant = (
    SELECT MAX(t2.recette - t2.carburant)
    FROM tournees t2
    WHERE DATE(t2.date_heure_debut) = DATE(t.date_heure_debut)
)
ORDER BY jour;

-- 5. Motos disponibles a une date donnee
-- Remplacer 2026-12-05 par la date souhaitee.
SELECT
    m.id,
    m.immatriculation
FROM motos m
WHERE NOT EXISTS (
    SELECT 1
    FROM pannes p
    WHERE p.moto_id = m.id
      AND p.date_debut <= '2026-12-05'
      AND (p.date_fin IS NULL OR p.date_fin >= '2026-12-05')
);

-- 6. Taux de panne mensuel par moto
-- Hypothese : 25 jours de travail par mois.
WITH jours_panne AS (
    SELECT
        moto_id,
        strftime('%Y-%m', date_debut) AS mois,
        SUM(
            julianday(
                MIN(COALESCE(date_fin, date('now')), date(date_debut, 'start of month', '+1 month', '-1 day'))
            ) - julianday(
                MAX(date_debut, date(date_debut, 'start of month'))
            ) + 1
        ) AS jours
    FROM pannes
    GROUP BY moto_id, mois
)
SELECT
    m.immatriculation AS moto,
    jp.mois,
    ROUND(jp.jours * 100.0 / 25, 2) AS taux_panne_pourcentage
FROM jours_panne jp
JOIN motos m ON m.id = jp.moto_id
ORDER BY jp.mois, moto;
