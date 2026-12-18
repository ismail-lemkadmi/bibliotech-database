# Journal des tests manuels

## Test 1 : Création de la base de données
- Action : Exécuter schema.sql.
- Résultat attendu : La base bibliotech_db et les tables sont créées.
- Résultat obtenu : Succès.
- Statut : PASS

## Test 2 : Insertion des adhérents
- Action : Exécuter seed.sql.
- Résultat attendu : Au moins 10 adhérents sont insérés.
- Résultat obtenu : 10 adhérents insérés.
- Statut : PASS

## Test 3 : Affichage des ouvrages
- Action : Exécuter une requête SELECT sur ouvrage.
- Résultat attendu : Les ouvrages sont affichés.
- Résultat obtenu : Les ouvrages sont affichés.
- Statut : PASS

## Test 4 : INNER JOIN
- Action : Exécuter la requête qui relie pret, adherent et ouvrage.
- Résultat attendu : Afficher les prêts avec le nom de l'adhérent et le titre de l'ouvrage.
- Résultat obtenu : Les informations sont affichées.
- Statut : PASS