-- 1. Liste par jour des motos et du livreur correspondant
SELECT DISTINCT DATE(t.debut) AS jour, m.immatriculation, l.nom, l.prenom
FROM tournees t
JOIN motos m    ON t.moto_id = m.id
JOIN livreurs l ON t.livreur_id = l.id
ORDER BY jour, m.immatriculation;

-- 1.a Colonne « kilomètres effectués »
SELECT DATE(t.debut) AS jour, m.immatriculation, l.nom, l.prenom,
        SUM(d.distance_km) AS km_effectues
FROM tournees t
JOIN motos m     ON t.moto_id = m.id
JOIN livreurs l  ON t.livreur_id = l.id
JOIN distances d ON t.depot_id = d.depot_id AND t.zone_id = d.zone_id
GROUP BY DATE(t.debut), m.id, m.immatriculation, l.id, l.nom, l.prenom
ORDER BY jour, m.immatriculation;

-- 1.b Colonne « montant recette »
SELECT DATE(t.debut) AS jour, m.immatriculation, l.nom, l.prenom,
        SUM(d.distance_km) AS km_effectues,
        SUM(t.recette)     AS montant_recette
FROM tournees t
JOIN motos m     ON t.moto_id = m.id
JOIN livreurs l  ON t.livreur_id = l.id
JOIN distances d ON t.depot_id = d.depot_id AND t.zone_id = d.zone_id
GROUP BY DATE(t.debut), m.id, m.immatriculation, l.id, l.nom, l.prenom
ORDER BY jour, m.immatriculation;

-- 1.c Colonne « montant carburant »
SELECT DATE(t.debut) AS jour, m.immatriculation, l.nom, l.prenom,
        SUM(d.distance_km) AS km_effectues,
        SUM(t.recette)     AS montant_recette,
        SUM(t.carburant)   AS montant_carburant
FROM tournees t
JOIN motos m     ON t.moto_id = m.id
JOIN livreurs l  ON t.livreur_id = l.id
JOIN distances d ON t.depot_id = d.depot_id AND t.zone_id = d.zone_id
GROUP BY DATE(t.debut), m.id, m.immatriculation, l.id, l.nom, l.prenom
ORDER BY jour, m.immatriculation;

-- 2. Total du bénéfice par moto
SELECT m.immatriculation, SUM(t.recette - t.carburant) AS benefice
FROM tournees t
JOIN motos m ON t.moto_id = m.id
GROUP BY m.id, m.immatriculation
ORDER BY benefice DESC;

-- 3. Total du bénéfice par jour
SELECT DATE(debut) AS jour, SUM(recette - carburant) AS benefice
FROM tournees
GROUP BY DATE(debut)
ORDER BY jour;

-- 4. Tournées les plus rentables par jour
SELECT DATE(t.debut) AS jour, t.id, m.immatriculation, l.nom, l.prenom,
        t.recette - t.carburant AS benefice
FROM tournees t
JOIN motos m    ON t.moto_id = m.id
JOIN livreurs l ON t.livreur_id = l.id
WHERE t.recette - t.carburant = (
    SELECT MAX(t2.recette - t2.carburant)
    FROM tournees t2
    WHERE DATE(t2.debut) = DATE(t.debut)
)
ORDER BY jour;