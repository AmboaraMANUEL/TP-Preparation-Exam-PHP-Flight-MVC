CREATE DATABASE livraison;
USE livraison;

CREATE TABLE motos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    marque VARCHAR(50) NOT NULL,
    carburant VARCHAR(20) NOT NULL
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

CREATE TABLE zones_livraison (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL
);

CREATE TABLE distances (
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    distance_km DECIMAL(6,2) NOT NULL,
    PRIMARY KEY (id_depot, id_zone),
    CONSTRAINT fk_distances_depot FOREIGN KEY (id_depot) REFERENCES depots(id),
    CONSTRAINT fk_distances_zone FOREIGN KEY (id_zone) REFERENCES zones_livraison(id),
    CONSTRAINT ck_distances_km CHECK (distance_km > 0)
);

CREATE TABLE tournees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_livreur INT NOT NULL,
    id_moto INT NOT NULL,
    id_depot INT NOT NULL,
    id_zone INT NOT NULL,
    debut DATETIME NOT NULL,
    fin DATETIME NOT NULL,
    recette DECIMAL(10,2) NOT NULL,
    carburant DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_tournees_livreur FOREIGN KEY (id_livreur) REFERENCES livreurs(id),
    CONSTRAINT fk_tournees_moto FOREIGN KEY (id_moto) REFERENCES motos(id),
    CONSTRAINT fk_tournees_distance FOREIGN KEY (id_depot, id_zone) REFERENCES distances(id_depot, id_zone),
    CONSTRAINT ck_tournees_dates CHECK (fin > debut),
    CONSTRAINT ck_tournees_montants CHECK (recette >= 0 AND carburant >= 0)
);

CREATE TABLE pannes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_moto INT NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE,
    CONSTRAINT fk_pannes_moto FOREIGN KEY (id_moto) REFERENCES motos(id),
    CONSTRAINT ck_pannes_dates CHECK (date_fin IS NULL OR date_fin >= date_debut)
);

CREATE TABLE versements_minimum (
    id_moto INT NOT NULL,
    date_effet DATE NOT NULL,
    montant DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_moto, date_effet),
    CONSTRAINT fk_versements_moto FOREIGN KEY (id_moto) REFERENCES motos(id),
    CONSTRAINT ck_versements_montant CHECK (montant >= 0)
);

CREATE TABLE parametres_salaire (
    date_effet DATE PRIMARY KEY,
    taux_1 DECIMAL(5,2) NOT NULL,
    taux_2 DECIMAL(5,2) NOT NULL,
    CONSTRAINT ck_parametres_taux CHECK (taux_1 BETWEEN 0 AND 100 AND taux_2 BETWEEN 0 AND 100)
);