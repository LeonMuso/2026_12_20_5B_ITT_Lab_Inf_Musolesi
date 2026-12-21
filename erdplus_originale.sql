CREATE TABLE PERSONA
(
  idPersona BIGINT NOT NULL,
  codiceFiscale CHAR(16) NOT NULL,
  nome VARCHAR(50) NOT NULL,
  cognome VARCHAR(50) NOT NULL,
  dataNascita DATE NOT NULL,
  PRIMARY KEY (idPersona),
  UNIQUE (codiceFiscale)
);

CREATE TABLE AUTOMOBILE
(
  idAutomobile BIGINT NOT NULL,
  targa VARCHAR(10) NOT NULL,
  modello VARCHAR(50) NOT NULL,
  annoImmatricolaizione YEAR NOT NULL,
  telaio CHAR(17) NOT NULL,
  marca VARCHAR(30) NOT NULL,
  PRIMARY KEY (idAutomobile),
  UNIQUE (targa),
  UNIQUE (telaio)
);

CREATE TABLE REVISIONE
(
  idRevisione BIGINT NOT NULL,
  dataRevisione DATE NOT NULL,
  esito VARCHAR(50) NOT NULL,
  chilometri INT NOT NULL,
  idAutomobile BIGINT NOT NULL,
  PRIMARY KEY (idRevisione),
  FOREIGN KEY (idAutomobile) REFERENCES AUTOMOBILE(idAutomobile)
);

CREATE TABLE PROPIETA
(
  dataFinale DATE,
  dataIniziale DATE NOT NULL,
  idPersona BIGINT NOT NULL,
  idAutomobile BIGINT NOT NULL,
  PRIMARY KEY (idPersona, idAutomobile),
  FOREIGN KEY (idPersona) REFERENCES PERSONA(idPersona),
  FOREIGN KEY (idAutomobile) REFERENCES AUTOMOBILE(idAutomobile)
);