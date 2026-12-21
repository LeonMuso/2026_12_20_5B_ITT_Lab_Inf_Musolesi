DROP DATABASE IF EXISTS motorizzazione;
CREATE DATABASE motorizzazione
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE motorizzazione;

CREATE TABLE Persona (
    idPersona     BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    codiceFiscale CHAR(16)        NOT NULL,
    nome          VARCHAR(50)     NOT NULL,
    cognome       VARCHAR(50)     NOT NULL,
    dataNascita   DATE            NOT NULL,
    PRIMARY KEY (idPersona),
    UNIQUE KEY uq_persona_cf (codiceFiscale)
) ENGINE = InnoDB;

CREATE TABLE Automobile (
    idAutomobile         BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    targa                VARCHAR(10)     NOT NULL,
    telaio               CHAR(17)        NOT NULL,
    marca                VARCHAR(30)     NOT NULL,
    modello              VARCHAR(50)     NOT NULL,
    annoImmatricolazione YEAR            NOT NULL,
    PRIMARY KEY (idAutomobile),
    UNIQUE KEY uq_automobile_targa (targa),
    UNIQUE KEY uq_automobile_telaio (telaio)
) ENGINE = InnoDB;

CREATE TABLE Proprieta (
    idProprieta  BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    idPersona    BIGINT UNSIGNED NOT NULL,
    idAutomobile BIGINT UNSIGNED NOT NULL,
    dataIniziale DATE            NOT NULL,
    dataFinale   DATE            NULL,
    PRIMARY KEY (idProprieta),
    UNIQUE KEY uq_proprieta (idPersona, idAutomobile, dataIniziale),
    KEY idx_proprieta_auto (idAutomobile, dataIniziale),
    CONSTRAINT fk_proprieta_persona
        FOREIGN KEY (idPersona) REFERENCES Persona (idPersona)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_proprieta_automobile
        FOREIGN KEY (idAutomobile) REFERENCES Automobile (idAutomobile)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_proprieta_date
        CHECK (dataFinale IS NULL OR dataFinale >= dataIniziale)
) ENGINE = InnoDB;

CREATE TABLE Revisione (
    idRevisione   BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    idAutomobile  BIGINT UNSIGNED NOT NULL,
    dataRevisione DATE            NOT NULL,
    esito         ENUM('regolare', 'da ripetere') NOT NULL,
    chilometri    INT             NOT NULL,
    PRIMARY KEY (idRevisione),
    CONSTRAINT fk_revisione_automobile
        FOREIGN KEY (idAutomobile) REFERENCES Automobile (idAutomobile)
        ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_revisione_km
        CHECK (chilometri >= 0)
) ENGINE = InnoDB;

-- Inserimento dati di prova
INSERT INTO Persona (codiceFiscale, nome, cognome, dataNascita) VALUES
('RSSMRA80A01H501U', 'Mario',    'Rossi',   '1980-01-01'),
('BNCLRA85M41F205X', 'Laura',    'Bianchi', '1985-08-01'),
('VRDGPP99C15L219K', 'Giuseppe', 'Verdi',   '1999-03-15'),
('NREANN02T50D612Z', 'Anna',     'Neri',    '2002-12-10');

INSERT INTO Automobile (targa, telaio, marca, modello, annoImmatricolazione) VALUES
('AB123CD', 'ZFA31200000123456', 'Fiat',       'Panda', 2015),
('EF456GH', 'WVWZZZ1KZ6W123456', 'Volkswagen', 'Golf',  2018),
('GH789LM', 'VF1RFB00X61234567', 'Renault',    'Clio',  2020);

INSERT INTO Proprieta (idPersona, idAutomobile, dataIniziale, dataFinale) VALUES
(1, 1, '2015-03-10', '2019-06-30'), -- Mario compra la Panda
(2, 1, '2019-07-01', '2023-02-15'), -- la vende a Laura
(1, 1, '2023-02-16', NULL),         -- e la ricompra
(1, 2, '2018-05-20', NULL),         -- Golf cointestata a Mario
(2, 2, '2018-05-20', NULL),         -- e a Laura
(3, 3, '2020-09-01', NULL);         -- Giuseppe e la Clio

INSERT INTO Revisione (idAutomobile, dataRevisione, esito, chilometri) VALUES
(1, '2019-03-15', 'regolare',    45000),
(1, '2021-03-20', 'da ripetere', 72000),
(2, '2022-05-10', 'regolare',    38500);