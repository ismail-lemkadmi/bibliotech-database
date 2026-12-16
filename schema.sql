CREATE DATABASE bibliotech_db ;
    USE bibliotech_db; 
CREATE TABLE adherent (
    id_adherent INT PRIMARY KEY,
    nom_adherent VARCHAR(100) NOT NULL,
    prenom_adherent  VARCHAR(100) NOT NULL,
    email_adherent VARCHAR(255) UNIQUE,
    telephone_adherent VARCHAR(30) NOT NULL,
    date_inscription DATE , 
    STATUS_adherent ENUM('ACTIF', 'SUSPENDU') NOT NULL DEFAULT 'ACTIF'
);
CREATE TABLE ouvrage (
    id_ouvrage INT PRIMARY KEY,
    titre VARCHAR(255) NOT NULL,
    auteur  VARCHAR(150) NOT NULL,
    isbn  VARCHAR(20) UNIQUE,
    annee_publication INT,
    nombre_exemplaires INT NOT NULL
);
CREATE TABLE categorie(
    id INT PRIMARY KEY,
    libelle VARCHAR(100) UNIQUE,
    description_categorie TEXT 
);
CREATE TABLE pret (
    id_pret INT PRIMARY KEY,
    date_sortie DATE NOT NULL,
    date_retour_prevue DATE NOT NULL,
    date_retour_reelle DATE NULL,
    id_adherent INT NOT NULL,
    id_ouvrage INT NOT NULL,
    CONSTRAINT fk_adherent_pret FOREIGN KEY (id_adherent) REFERENCES adherent(id_adherent) ON DELETE CASCADE , 
    CONSTRAINT fk_pret_ouvrage FOREIGN KEY (id_ouvrage)  REFERENCES ouvrage(id_ouvrage) ON DELETE CASCADE 
);

CREATE TABLE ouvrage_categorie(
    id_ouvrage INT NOT NULL,
    id_categorie INT NOT NULL,
    PRIMARY KEY(id_ouvrage, id_categorie),
    CONSTRAINT fk_ouvrage_categorie FOREIGN KEY (id_ouvrage) REFERENCES ouvrage(id_ouvrage) ON DELETE CASCADE, 
    CONSTRAINT fk_categorie_ouvrage FOREIGN KEY (id_categorie) REFERENCES categorie(id) ON DELETE CASCADE 
);
