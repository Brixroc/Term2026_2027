DROP TABLE IF EXISTS Eleve;
CREATE TABLE Eleve(nom VARCHAR(255) PRIMARY KEY, prenom VARCHAR(255) UNIQUE NOT NULL, naissance DATE, adresse VARCHAR(255), cp CHAR(5), age INT CHECK(age >= 18), email VARCHAR(20));
--------------------------------------------
DROP TABLE IF EXISTS Joueur;
CREATE TABLE Joueur(nom VARCHAR(255), prenom VARCHAR(255), CouleurMaillot VARCHAR(30), Salaire NUMERIC(9, 2), tel VARCHAR(30));