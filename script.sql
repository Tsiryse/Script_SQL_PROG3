-- 1
SELECT *
FROM livre
WHERE id_categorie = 3 AND annee_parution > 2000
ORDER BY annee_parution;

-- 2
SELECT *
FROM adherent
WHERE LOWER(email) LIKE 'm%';

-- 3
SELECT *
FROM emprunt
WHERE date_emprunt >= '2026-10-01' AND date_emprunt < '2026-11-01'
ORDER BY date_emprunt;

-- 4
SELECT e.code_barre, l.titre, c.libelle
FROM exemplaire e
JOIN livre l ON l.id_livre = e.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE e.etat = 'mauvais';

-- 5
SELECT l.titre, c.libelle
FROM livre l
JOIN categorie c ON c.id_categorie = l.id_categorie
JOIN ecrire ec ON ec.id_livre = l.id_livre
JOIN auteur a ON a.id_auteur = ec.id_auteur
WHERE a.prenom = 'Albert' AND a.nom = 'Camus';

-- 6
SELECT em.date_emprunt, l.titre, em.date_retour
FROM emprunt em
JOIN adherent a ON a.id_adherent = em.id_adherent
JOIN exemplaire e ON e.id_exemplaire = em.id_exemplaire
JOIN livre l ON l.id_livre = e.id_livre
WHERE a.prenom = 'Lova' AND a.nom = 'Rasoanaivo'
ORDER BY em.date_emprunt DESC;

-- 7
SELECT f.*
FROM adherent f
JOIN adherent p ON p.id_adherent = f.id_parrain
WHERE p.prenom = 'Andrianina' AND p.nom = 'Rakotomalala';

-- 8
SELECT l.titre
FROM livre l
LEFT JOIN exemplaire e ON e.id_livre = l.id_livre
LEFT JOIN emprunt em ON em.id_exemplaire = e.id_exemplaire
GROUP BY l.id_livre, l.titre
HAVING COUNT(em.id_emprunt) = 0;

-- 9
SELECT a.nom, a.prenom, COUNT(*) AS nb_livres
FROM auteur a
JOIN ecrire ec ON ec.id_auteur = a.id_auteur
GROUP BY a.id_auteur, a.nom, a.prenom
HAVING COUNT(*) >= 2;

-- 10
SELECT l.titre, COUNT(*) AS nb_emprunts
FROM livre l
JOIN exemplaire e ON e.id_livre = l.id_livre
JOIN emprunt em ON em.id_exemplaire = e.id_exemplaire
GROUP BY l.id_livre, l.titre
ORDER BY nb_emprunts DESC
LIMIT 5;

-- 11
SELECT a.nom, a.prenom, COUNT(*) AS nb_retards
FROM adherent a
JOIN emprunt em ON em.id_adherent = a.id_adherent
WHERE em.date_retour > em.date_retour_prevue
GROUP BY a.id_adherent, a.nom, a.prenom
ORDER BY nb_retards DESC;

-- 12
SELECT p.nom, p.prenom, COUNT(*) AS nb_filleuls
FROM adherent p
JOIN adherent f ON f.id_parrain = p.id_adherent
GROUP BY p.id_adherent, p.nom, p.prenom;

-- 13
SELECT c.libelle, ROUND(AVG(em.date_retour - em.date_emprunt), 1) AS duree_moyenne
FROM emprunt em
JOIN exemplaire e ON e.id_exemplaire = em.id_exemplaire
JOIN livre l ON l.id_livre = e.id_livre
JOIN categorie c ON c.id_categorie = l.id_categorie
WHERE em.date_retour IS NOT NULL
GROUP BY c.id_categorie, c.libelle;

-- 14
SELECT a.nom, a.prenom, COUNT(*) AS nb_en_cours
FROM adherent a
JOIN emprunt em ON em.id_adherent = a.id_adherent
WHERE em.date_retour IS NULL
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(*) > 1;

-- 15
SELECT c.libelle,
       COUNT(DISTINCT l.id_livre) AS nb_livres,
       COUNT(DISTINCT e.id_exemplaire) AS nb_exemplaires,
       COUNT(em.id_emprunt) AS nb_emprunts
FROM categorie c
LEFT JOIN livre l ON l.id_categorie = c.id_categorie
LEFT JOIN exemplaire e ON e.id_livre = l.id_livre
LEFT JOIN emprunt em ON em.id_exemplaire = e.id_exemplaire
GROUP BY c.id_categorie, c.libelle;
