DROP DATABASE IF EXISTS livraison;
CREATE DATABASE livraison;
USE livraison;

CREATE TABLE motos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    marque VARCHAR(50) NOT NULL
);

CREATE TABLE livreurs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL
);

CREATE TABLE depots (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    adresse VARCHAR(100) NOT NULL
);

CREATE TABLE zones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE distances (
    depot_id INT NOT NULL,
    zone_id INT NOT NULL,
    distance_km DECIMAL(6,2) NOT NULL,        
    PRIMARY KEY (depot_id, zone_id),
    CONSTRAINT fk_distances_depot FOREIGN KEY (depot_id) REFERENCES depots(id),
    CONSTRAINT fk_distances_zone FOREIGN KEY (zone_id) REFERENCES zones(id),
    CONSTRAINT ck_distances_km CHECK (distance_km > 0)
);

CREATE TABLE tournees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    livreur_id INT NOT NULL,
    moto_id INT NOT NULL,
    depot_id INT NOT NULL,
    zone_id INT NOT NULL,
    debut DATETIME NOT NULL,
    fin DATETIME NOT NULL,
    recette DECIMAL(10,2) NOT NULL,           
    carburant DECIMAL(10,2) NOT NULL,         
    CONSTRAINT fk_tournees_livreur FOREIGN KEY (livreur_id) REFERENCES livreurs(id),
    CONSTRAINT fk_tournees_moto FOREIGN KEY (moto_id) REFERENCES motos(id),
    CONSTRAINT fk_tournees_distance FOREIGN KEY (depot_id, zone_id) REFERENCES distances(depot_id, zone_id),
    CONSTRAINT ck_tournees_dates CHECK (fin > debut),
    CONSTRAINT ck_tournees_montants CHECK (recette >= 0 AND carburant >= 0)
);

CREATE TABLE pannes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    moto_id INT NOT NULL,
    debut_date DATE NOT NULL,
    fin_date DATE NULL,                       
    CONSTRAINT fk_pannes_moto FOREIGN KEY (moto_id) REFERENCES motos(id),
    CONSTRAINT ck_pannes_dates CHECK (fin_date IS NULL OR fin_date >= debut_date)
);

CREATE TABLE versements_minimum (
    moto_id INT NOT NULL,
    effet_date DATE NOT NULL,
    montant DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (moto_id, effet_date),
    CONSTRAINT fk_versements_moto FOREIGN KEY (moto_id) REFERENCES motos(id),
    CONSTRAINT ck_versements_montant CHECK (montant >= 0)
);

CREATE TABLE parametres_salaire (
    effet_date DATE PRIMARY KEY,
    taux_atteint DECIMAL(5,2) NOT NULL,       -- 25 % : versement >= minimum
    taux_non_atteint DECIMAL(5,2) NOT NULL,   -- 8 % : versement < minimum
    CONSTRAINT ck_parametres_taux CHECK (taux_atteint BETWEEN 0 AND 100 AND taux_non_atteint BETWEEN 0 AND 100)
);

-- CREATE INDEX idx_tournees_moto_debut ON tournees (moto_id, debut);
-- CREATE INDEX idx_tournees_livreur_debut ON tournees (livreur_id, debut);
-- CREATE INDEX idx_pannes_moto ON pannes (moto_id, debut_date); --Pour les cheavauchements
