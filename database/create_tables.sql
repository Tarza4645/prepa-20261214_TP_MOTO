
CREATE DATABASE IF NOT EXISTS coop CHARACTER SET utf8mb4;
USE coop;

DROP TABLE IF EXISTS tournees;
DROP TABLE IF EXISTS pannes;
DROP TABLE IF EXISTS versements_min;
DROP TABLE IF EXISTS parametres_salaire;
DROP TABLE IF EXISTS distances;
DROP TABLE IF EXISTS zones;
DROP TABLE IF EXISTS depots;
DROP TABLE IF EXISTS motos;
DROP TABLE IF EXISTS livreurs;

CREATE TABLE livreurs (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nom       VARCHAR(100) NOT NULL,
    prenom    VARCHAR(100) NOT NULL,
    telephone VARCHAR(20)  NOT NULL
);

CREATE TABLE motos (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    marque          VARCHAR(50),
    modele          VARCHAR(50)
);


CREATE TABLE depots (
    id  INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE zones (
    id  INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE distances (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    depot_id    INT NOT NULL,
    zone_id     INT NOT NULL,
    distance_km DECIMAL(6,2) NOT NULL CHECK (distance_km > 0),
    UNIQUE (depot_id, zone_id),
    FOREIGN KEY (depot_id) REFERENCES depots(id) ON DELETE CASCADE,
    FOREIGN KEY (zone_id)  REFERENCES zones(id)  ON DELETE CASCADE
);

CREATE TABLE tournees (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    moto_id    INT NOT NULL,
    livreur_id INT NOT NULL,
    depot_id   INT NOT NULL,
    zone_id    INT NOT NULL,
    debut      DATETIME NOT NULL,
    fin        DATETIME NOT NULL,
    recette    DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (recette >= 0),
    carburant  DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (carburant >= 0),
    CHECK (fin >= debut),
    INDEX idx_tournees_jour (debut),
    INDEX idx_tournees_moto (moto_id, debut),
    INDEX idx_tournees_livreur (livreur_id, debut),
    FOREIGN KEY (moto_id)    REFERENCES motos(id),
    FOREIGN KEY (livreur_id) REFERENCES livreurs(id),
    FOREIGN KEY (depot_id, zone_id) REFERENCES distances(depot_id, zone_id)
);


CREATE TABLE pannes (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    moto_id     INT NOT NULL,
    date_debut  DATE NOT NULL,
    date_fin    DATE NOT NULL,
    description VARCHAR(255),
    CHECK (date_fin >= date_debut),
    INDEX idx_pannes_moto (moto_id, date_debut, date_fin),
    FOREIGN KEY (moto_id) REFERENCES motos(id) ON DELETE CASCADE
);


CREATE TABLE parametres_salaire (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    date_effectif DATE NOT NULL UNIQUE,
    taux_bas      DECIMAL(5,4) NOT NULL CHECK (taux_bas  BETWEEN 0 AND 1),  
    taux_haut     DECIMAL(5,4) NOT NULL CHECK (taux_haut BETWEEN 0 AND 1), 
    CHECK (taux_haut >= taux_bas)
);


CREATE TABLE versements_min (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    moto_id       INT NOT NULL,
    date_effectif DATE NOT NULL,
    montant       DECIMAL(12,2) NOT NULL CHECK (montant >= 0),
    UNIQUE (moto_id, date_effectif),
    FOREIGN KEY (moto_id) REFERENCES motos(id)
);