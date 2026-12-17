USE bibliotech_db;



SELECT *
FROM adherent
WHERE STATUS_adherent = 'ACTIF';




SELECT *
FROM ouvrage
WHERE nombre_exemplaires > 0
ORDER BY nombre_exemplaires DESC
LIMIT 5;


SELECT
    pret.id_pret,
    adherent.nom_adherent,
    adherent.prenom_adherent,
    ouvrage.titre,
    pret.date_sortie,
    pret.date_retour_prevue,
    pret.date_retour_reelle
FROM pret
INNER JOIN adherent
    ON pret.id_adherent = adherent.id_adherent
INNER JOIN ouvrage
    ON pret.id_ouvrage = ouvrage.id_ouvrage;


SELECT
    ouvrage.id_ouvrage,
    ouvrage.titre,
    COUNT(pret.id_pret) AS nombre_prets
FROM ouvrage
LEFT JOIN pret
    ON ouvrage.id_ouvrage = pret.id_ouvrage
GROUP BY ouvrage.id_ouvrage, ouvrage.titre;


SELECT COUNT(*) AS nombre_total_prets
FROM pret;




SELECT
    adherent.id_adherent,
    adherent.nom_adherent,
    adherent.prenom_adherent,
    COUNT(pret.id_pret) AS nombre_prets
FROM adherent
INNER JOIN pret
    ON adherent.id_adherent = pret.id_adherent
GROUP BY
    adherent.id_adherent,
    adherent.nom_adherent,
    adherent.prenom_adherent
HAVING COUNT(pret.id_pret) >= 2;



SELECT
    ouvrage.id_ouvrage,
    ouvrage.titre,
    COUNT(pret.id_pret) AS nombre_emprunts
FROM ouvrage
INNER JOIN pret
    ON ouvrage.id_ouvrage = pret.id_ouvrage
GROUP BY ouvrage.id_ouvrage, ouvrage.titre
HAVING COUNT(pret.id_pret) >= 1
ORDER BY nombre_emprunts DESC;




SELECT
    ouvrage.id_ouvrage,
    ouvrage.titre
FROM ouvrage
LEFT JOIN pret
    ON ouvrage.id_ouvrage = pret.id_ouvrage
WHERE pret.id_pret IS NULL;






SELECT SUM(nombre_exemplaires) AS total_exemplaires
FROM ouvrage;




SELECT
    categorie.libelle,
    COUNT(ouvrage_categorie.id_ouvrage) AS nombre_ouvrages
FROM categorie
INNER JOIN ouvrage_categorie
    ON categorie.id = ouvrage_categorie.id_categorie
GROUP BY categorie.id, categorie.libelle
HAVING COUNT(ouvrage_categorie.id_ouvrage) >= 1;