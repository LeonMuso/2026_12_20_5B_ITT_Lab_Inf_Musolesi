
--Query 1: con questa query, capiamo chi e da quanto tempo, una macchina sia in possesso da una persona

SELECT a.targa, a.modello, pe.cognome, pe.nome, pr.dataIniziale
FROM Proprieta pr
JOIN Automobile a ON a.idAutomobile = pr.idAutomobile
JOIN Persona pe ON pe.idPersona = pr.idPersona
WHERE pr.dataFinale IS NULL
ORDER BY a.targa;


--Query 2: da questa query possiamo notare, che l'unica persona che non ha mai posseduto un automobile e' Anna Neri

SELECT pe.cognome, pe.nome
FROM Persona pe
LEFT JOIN Proprieta pr ON pr.idPersona = pe.idPersona
WHERE pr.idProprieta IS NULL;


--Query 3: da questa query vediamo, invece, lo storico di una determinata macchina, quindi chi l'ha posseduta per quanto tempo e chi e' l'ultimo proprietario al momento

SELECT pe.cognome, pr.dataIniziale, pr.dataFinale
FROM proprieta pr
JOIN automobile a ON a.idAutomobile = pr.idAutomobile
JOIN persona pe ON pr.idPersona = pe.idPersona
WHERE a.targa = 'AB123CD'
ORDER BY pr.dataIniziale;


--Query 4: da questa query possiamo vedere, che guarda tutte le revisioni fatte ad una macchina, con targa x, e ci da l'ultima effettuata

SELECT a.targa, MAX(r.dataRevisione) AS ultimaRevisione
FROM Automobile a
LEFT JOIN Revisione r ON r.idAutomobile = a.idAutomobile
GROUP BY a.idAutomobile, a.targa
ORDER BY a.targa;
