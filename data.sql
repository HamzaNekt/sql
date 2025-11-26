CREATE TABLE CLIENTS (
    id_client INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    region VARCHAR(100),
    CONSTRAINT chk_email CHECK (email LIKE '%@%')
);

-- Création de la table FOURNISSEURS
CREATE TABLE FOURNISSEURS (
    id_fournisseur INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(150) NOT NULL,
    pays VARCHAR(100) NOT NULL
);

-- Création de la table PRODUITS
CREATE TABLE PRODUITS (
    id_produit INT PRIMARY KEY AUTO_INCREMENT,
    nom_produit VARCHAR(200) NOT NULL,
    prix DECIMAL(10, 2) NOT NULL,
    id_fournisseur INT NOT NULL,
    CONSTRAINT fk_produits_fournisseurs FOREIGN KEY (id_fournisseur) 
        REFERENCES FOURNISSEURS(id_fournisseur)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_prix CHECK (prix > 0)
);

-- Création de la table COMMANDES
CREATE TABLE COMMANDES (
    id_commande INT PRIMARY KEY AUTO_INCREMENT,
    id_client INT NOT NULL,
    id_produit INT NOT NULL,
    date_commande DATE NOT NULL DEFAULT (CURRENT_DATE),
    quantite INT NOT NULL,
    CONSTRAINT fk_commandes_clients FOREIGN KEY (id_client) 
        REFERENCES CLIENTS(id_client)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_commandes_produits FOREIGN KEY (id_produit) 
        REFERENCES PRODUITS(id_produit)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT chk_quantite CHECK (quantite > 0)
);

-- Création de la table LIVRAISONS
CREATE TABLE LIVRAISONS (
    id_livraison INT PRIMARY KEY AUTO_INCREMENT,
    id_commande INT NOT NULL UNIQUE,
    date_livraison DATE,
    statut VARCHAR(50) NOT NULL DEFAULT 'En attente',
    CONSTRAINT fk_livraisons_commandes FOREIGN KEY (id_commande) 
        REFERENCES COMMANDES(id_commande)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT chk_statut CHECK (statut IN ('En attente', 'En cours', 'Livrée', 'Annulée'))
);
