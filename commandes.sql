/*DROP TABLE IF EXISTS Eleve;
CREATE TABLE Eleve(nom VARCHAR(255) PRIMARY KEY, prenom VARCHAR(255) UNIQUE NOT NULL, naissance DATE, adresse VARCHAR(255), cp CHAR(5), age INT CHECK(age >= 18), email VARCHAR(20), CHECK(email LIKE '%@%.__'));
--------------------------------------------
DROP TABLE IF EXISTS Joueur;
CREATE TABLE Joueur(nom VARCHAR(255), prenom VARCHAR(255), CouleurMaillot VARCHAR(30), Salaire NUMERIC(9, 2), tel VARCHAR(30));
---------------------------------------------
DROP TABLE IF EXISTS Agent;
CREATE TABLE Agent(AgentId INT PRIMARY KEY, Nom VARCHAR(255), Ville VARCHAR(255), Salaire NUMERIC(4, 2) CHECK(Salaire < 10000));*/
--------------------------
/*DROP TABLE IF EXISTS Eleve;*/
/*DROP TABLE IF EXISTS Matiere*/
/*CREATE TABLE ELEVE(eleveid INT PRIMARY KEY, nom VARCHAR(255) NOT NULL, prenom VARCHAR(255) NOT NULL, naissance DATE NOT NULL);*/
/*CREATE TABLE Matiere(matiereid INT PRIMARY KEY, nom VARCHAR(255) NOT NULL, eleveid INT, FOREIGN KEY(eleveid) REFERENCES Eleve);
--------------------------
DROP TABLE IF EXISTS vendeur;
DROP TABLE IF EXISTS Client;
DROP TABLE IF EXISTS Commande;
CREATE TABLE vendeur(vendeurid INTEGER NOT NULL , nom VARCHAR(255) NOT NULL, ville VARCHAR(255), salaire DECIMAL(10,2), PRIMARY KEY(vendeurid));
CREATE TABLE Client(clientid INTEGER NOT NULL, nom VARCHAR(255), ville VARCHAR(255), vendeurid INTEGER, PRIMARY KEY(clientid), FOREIGN KEY(vendeurid) REFERENCES vendeur(vendeurid));
CREATE TABLE Commande(commandeid INTEGER NOT NULL, prix DECIMAL(10, 2), vendeurid INTEGER NOT NULL, clientid INTEGER NOT NULL, PRIMARY KEY(commandeid), FOREIGN KEY(clientid) REFERENCES Client(clientid), FOREIGN KEY(vendeurid) REFERENCES vendeur(vendeurid));*/
--------------------
CREATE TABLE Proprietaire (
    proid INT PRIMARY KEY,
    nom VARCHAR(255),
    prenom VARCHAR(255)
);

CREATE TABLE animal (
    amiid INT PRIMARY KEY,
    espece VARCHAR(255),
    sexe CHAR(1),
    naissance DATE,
    nom VARCHAR(255),
    commentaire TEXT,
    proid INT,
    FOREIGN KEY(proid) REFERENCES Proprietaire(proid)
);

INSERT INTO Proprietaire
VALUES 
(1, 'NICOLAS', 'Patrice'),
(2,'Duhem','Aude');

INSERT INTO animal
VALUES 
(1, 'Chien', 'M',  '2015-02-01','Linux', 'Gentil', 1),
(2, 'Chat', NULL, '2020-11-01','Pilpoile', NULL, 1),
(3, 'Chien', 'F', '2017-04-01', 'Nova', 'Peureuse',2),
(4, 'Lapin', 'M', '2020-07-01', 'Jannot', NULL,2);
SELECT * FROM animal;
SELECT * FROM Proprietaire;
SELECT nom, espece, sexe 
FROM animal
WHERE commentaire IS NULL;
SELECT nom, espece, sexe
FROM animal
WHERE nom <> %i%;
