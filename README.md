\# Database Motorizzazione



\## Schema logico del database



```mermaid

erDiagram

&#x20;   Persona {

&#x20;       BIGINT idPersona PK

&#x20;       CHAR codiceFiscale UK

&#x20;       VARCHAR nome

&#x20;       VARCHAR cognome

&#x20;       DATE dataNascita

&#x20;   }



&#x20;   Automobile {

&#x20;       BIGINT idAutomobile PK

&#x20;       VARCHAR targa UK

&#x20;       CHAR telaio UK

&#x20;       VARCHAR marca

&#x20;       VARCHAR modello

&#x20;       YEAR annoImmatricolazione

&#x20;   }



&#x20;   Proprieta {

&#x20;       BIGINT idProprieta PK

&#x20;       BIGINT idPersona FK

&#x20;       BIGINT idAutomobile FK

&#x20;       DATE dataIniziale

&#x20;       DATE dataFinale

&#x20;   }



&#x20;   Revisione {

&#x20;       BIGINT idRevisione PK

&#x20;       BIGINT idAutomobile FK

&#x20;       DATE dataRevisione

&#x20;       ENUM esito

&#x20;       INT chilometri

&#x20;   }



&#x20;   Persona ||--o{ Proprieta : "possiede"

&#x20;   Automobile ||--o{ Proprieta : "appartiene\_a"

&#x20;   Automobile ||--o{ Revisione : "effettua"

```



\## Proprietari attuali (Query 1)



| targa | modello | cognome | nome | dataIniziale |

| :--- | :--- | :--- | :--- | :--- |

| AB123CD | Panda | Rossi | Mario | 2023-02-16 |

| EF456GH | Golf | Rossi | Mario | 2018-05-20 |

| EF456GH | Golf | Bianchi | Laura | 2018-05-20 |

| GH789LM | Clio | Verdi | Giuseppe | 2020-09-01 |



\## Perché la chiave di `Proprieta` è stata corretta



ERDPlus genera automaticamente la chiave primaria composta `(idPersona, idAutomobile)`, che impedisce a una stessa persona di riacquistare in un secondo momento un'automobile già posseduta in passato (causando l'errore `1062` di chiave duplicata).  

Per risolvere il problema è stata introdotta la chiave primaria surrogata `idProprieta` (`BIGINT UNSIGNED AUTO\_INCREMENT`), che identifica in modo univoco ogni singolo periodo di proprietà.  

Per evitare duplicati nella stessa data è stato infine aggiunto il vincolo `UNIQUE` sulla terna `(idPersona, idAutomobile, dataIniziale)`.

