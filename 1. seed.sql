USE bibliotech_db;

INSERT INTO adherent (
    id_adherent,
    nom_adherent,
    prenom_adherent,
    email_adherent,
    telephone_adherent,
    date_inscription
)
VALUES
(1, 'Alami', 'Youssef', 'youssef@gmail.com', '0611111111', '2026-01-10'),
(2, 'Amrani', 'Sara', 'sara@gmail.com', '0622222222', '2026-01-15'),
(3, 'Bennani', 'Omar', 'omar@gmail.com', '0633333333', '2026-02-01'),
(4, 'Idrissi', 'Salma', 'salma@gmail.com', '0644444444', '2026-02-10'),
(5, 'Karimi', 'Hamza', 'hamza@gmail.com', '0655555555', '2026-03-01'),
(6, 'Fassi', 'Imane', 'imane@gmail.com', '0666666666', '2026-03-15'),
(7, 'Tazi', 'Adam', 'adam@gmail.com', '0677777777', '2026-04-01'),
(8, 'Naciri', 'Meryem', 'meryem@gmail.com', '0688888888', '2026-04-10'),
(9, 'Bouzid', 'Anas', 'anas@gmail.com', '0699999999', '2026-05-01'),
(10, 'Rami', 'Nour', 'nour@gmail.com', '0600000000', '2026-05-15');



INSERT INTO ouvrage (
    id_ouvrage,
    titre,
    auteur,
    isbn,
    annee_publication,
    nombre_exemplaires
)
VALUES
(1, 'Apprendre SQL', 'zakaria bensaid', 'ISBN001', 2022, 5),
(2, 'JavaScript Facile', 'zakria tafilalt', 'ISBN002', 2023, 4),
(3, 'HTML et CSS', 'Sara Brown', 'ISBN003', 2021, 6),
(4, 'Python Debutant', 'David Lee', 'ISBN004', 2024, 3),
(5, 'PHP pour tous', 'Karim Amine', 'ISBN005', 2022, 4),
(6, 'Les Bases de Java', 'Paul Martin', 'ISBN006', 2020, 5),
(7, 'Clean Code', 'Robert Martin', 'ISBN007', 2008, 3),
(8, 'L informatique', 'Ali Hassan', 'ISBN008', 2021, 4),
(9, 'Reseaux Informatiques', 'John Doe', 'ISBN009', 2022, 2),
(10, 'Base de Donnees', 'Ahmed Karim', 'ISBN010', 2023, 5),
(11, 'Algorithmique', 'Sara Ali', 'ISBN011', 2020, 3),
(12, 'Developpement Web', 'Omar Said', 'ISBN012', 2024, 4),
(13, 'Introduction a Linux', 'David Kim', 'ISBN013', 2021, 3),
(14, 'Git et GitHub', 'John Smith', 'ISBN014', 2023, 5),
(15, 'Programmation C', 'Paul Lee', 'ISBN015', 2019, 2),
(16, 'Angular Debutant', 'Sara Brown', 'ISBN016', 2024, 3),
(17, 'React Guide', 'Ahmed Ali', 'ISBN017', 2025, 4),
(18, 'Node.js', 'Karim Amine', 'ISBN018', 2023, 3),
(19, 'UML Facile', 'Omar Said', 'ISBN019', 2022, 2),
(20, 'Cybersecurite', 'David Lee', 'ISBN020', 2025, 4);


INSERT INTO categorie (
    id,
    libelle,
    description_categorie
)
VALUES
(1, 'Programmation', 'Livres de programmation'),
(2, 'Web', 'Developpement web'),
(3, 'Reseaux', 'Reseaux informatiques'),
(4, 'Bases de donnees', 'Gestion des bases de donnees'),
(5, 'Informatique', 'Culture informatique');



INSERT INTO pret (
    id_pret,
    date_sortie,
    date_retour_prevue,
    date_retour_reelle,
    id_adherent,
    id_ouvrage
)
VALUES
(1, '2026-12-01', '2026-12-10', '2026-12-09', 1, 1),
(2, '2026-12-02', '2026-12-10', '2026-12-13', 2, 2),
(3, '2026-12-03', '2026-12-12', NULL, 3, 3),
(4, '2026-12-04', '2026-12-15', '2026-12-14', 4, 4),
(5, '2026-12-05', '2026-12-12', NULL, 5, 5),
(6, '2026-11-20', '2026-11-30', '2026-12-03', 6, 6),
(7, '2026-12-06', '2026-12-20', NULL, 7, 7),
(8, '2026-11-25', '2026-12-05', '2026-12-04', 8, 8),
(9, '2026-12-07', '2026-12-17', NULL, 9, 9),
(10, '2026-12-08', '2026-12-15', '2026-12-16', 10, 10),
(11, '2026-12-01', '2026-12-11', '2026-12-10', 1, 11),
(12, '2026-12-02', '2026-12-12', NULL, 2, 12),
(13, '2026-12-03', '2026-12-18', NULL, 3, 13),
(14, '2026-11-15', '2026-11-25', '2026-11-30', 4, 14),
(15, '2026-12-09', '2026-12-19', NULL, 5, 15);

