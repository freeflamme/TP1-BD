TRUNCATE TABLE
    utilisation_arme,
    participation_match,
    membre_equipe,
    manche,
    match,
    arme,
    agent,
    joueur,
    equipe,
    tournoi,
    carte
RESTART IDENTITY CASCADE;

INSERT INTO carte(nom_carte, localisation, est_active) VALUES
('Corrode', 'Mont-Saint-Michel, France',TRUE),
('Bind','Rabat, Maroc', TRUE),
('Haven', 'Thimphou, Bhoutan', TRUE),
('Abyss','Sud Jan, Jan Mayen, Norvège', TRUE),
('Lotus','Ghats occidentaux, Inde', TRUE),
('Summit','Greffage Zhang, Hunan, Chine', TRUE),
('Sunset','Los Angeles, Californie', TRUE);

INSERT INTO tournoi (nom_tournoi, date_debut, date_fin, cashprize) VALUES
('VCT Kickoff 2026', '2026-02-15', '2026-03-02', 250000.00),
('Masters Madrid 2026', '2026-03-14', '2026-03-24', 500000.00),
('VCT Stage 1 2026', '2026-04-03', '2026-05-12', 200000.00),
('Coupe Universitaire Québec', '2026-10-10', '2026-10-12', 5000.00),
('Champions 2026', '2026-08-01', '2026-08-25', 2250000.00);

INSERT INTO equipe(nom_equipe, tag_equipe, date_creation) VALUES
('Sentinels', 'SEN', '2020-04-28'),
('Fnatic', 'FNC', '2021-02-03'),
('Karmine Corp', 'KC', '2022-05-05'),
('Paper Rex', 'PRX', '2021-02-08'),
('LOUD', 'LOUD', '2022-02-03'),
('Gentle mates', 'M8','2023-04-13');

INSERT INTO joueur (pseudo, tag, region, date_inscription, rang_actuel) VALUES
('Boaster', 'M8EU', 'EU', '2020-06-10', 'Radiant'),
('Alfajer', 'M8EU', 'EU', '2021-05-01', 'Radiant'),
('kozzy', 'M8EU', 'EU', '2023-01-15', 'Radiant'),
('Magnum', 'M8EU', 'EU', '2020-07-01', 'Immortel 3'),
('Ruxic', 'M8EU', 'EU', '2022-03-10', 'Radiant'),
('f0rsakeN', 'PRXAP', 'AP', '2020-08-04', 'Radiant'),
('something', 'PRXAP', 'AP', '2021-02-28', 'Radiant'),
('invy', 'PRXAP', 'AP','2022-04-10', 'Radiant'),
('PatMen', 'PRXAP', 'AP', '2023-05-12', 'Immortel 3'),
('Primmie', 'PRXAP', 'AP', '2022-08-20', 'Radiant');

INSERT INTO agent (nom_agent, role, date_sortie) VALUES
('Jett', 'Duelliste', '2020-06-02'),
('Raze', 'Duelliste', '2020-06-02'),
('Omen', 'Controleur', '2020-06-02'),
('Astra', 'Controleur', '2021-03-02'),
('Sova', 'Initiateur', '2020-06-02'),
('Breach', 'Initiateur', '2020-06-02'),
('Cypher', 'Sentinelle', '2020-06-02'),
('Chamber', 'Sentinelle', '2021-11-16');

INSERT INTO arme (nom_arme, categorie, cout_credits, degats_tete) VALUES
('Classic', 'Arme de poing', 0, 70),
('Sheriff', 'Arme de poing', 800, 159),
('Spectre', 'Pistolet-mitrailleur', 1600, 78),
('Vandal', 'Fusil assaut', 2900, 160),
('Phantom', 'Fusil assaut', 2900, 156),
('Operator', 'Fusil de precision', 4700, 255),
('Judge', 'Fusil a pompe', 1850, 34);

INSERT INTO match (id_carte, id_tournoi, id_equipe_a, id_equipe_b, date_match, duree_minute, score_equipe_a, score_equipe_b) VALUES
(1,2,1,2,'2026-03-18 18:00:00', 48,13,10),
(3,2,1,2, '2026-03-19 20:30:00', 54, 11,13),
(6,4,2,1, '2026-10-11 14:00:00',41,13,8),
(2,5,2,1,'2026-08-15 16:00:00',62,15,13),
(5,NULL,2,1, '2026-11-05 21:15:00', 39,9,13),
(1,1,1,2, '2026-02-22 19:00:00', 45,13,7);

INSERT INTO manche (id_match, id_equipe_gagnante, numero_manche, condition_victoire, cote_attaquant) VALUES
(1, 1, 1, 'Elimination', 'Attaque'),
(1, 1, 2, 'Detonation du Spike', 'Attaque'),
(1, 1, 3, 'Desamorcage', 'Attaque'),
(1, 2, 13, 'Temps ecoule', 'Défense'),
(2, 1, 1, 'Elimination', 'Défense'),
(2, 1, 2, 'Detonation du Spike', 'Attaque'),
(3, 2, 1, 'Elimination', 'Attaque'),
(3, 2, 2, 'Desamorcage', 'Défense'),
(4, 1, 28, 'Elimination', 'Attaque'),
(6, 1, 20, 'Detonation du Spike', 'Attaque');


INSERT INTO membre_equipe (id_joueur, id_equipe, date_entree, date_sortie, role_equipe) VALUES
(1, 1, '2026-11-25', NULL, 'Capitaine'),
(2, 1, '2026-11-25', NULL, 'Titulaire'),
(3, 1, '2026-11-25', NULL, 'Titulaire'),
(4, 1, '2026-11-25', NULL, 'Titulaire'),
(5, 1, '2026-11-25', NULL, 'Titulaire'),
(6, 2, '2021-02-08', NULL, 'Capitaine'),
(7, 2, '2023-03-22', NULL, 'Titulaire'),
(8, 2, '2025-12-16', NULL, 'Titulaire'),
(9, 2, '2026-11-19', NULL, 'Titulaire'),
(10, 2, '2026-11-19', NULL, 'Titulaire');

INSERT INTO participation_match (id_joueur, id_match, id_agent, kills, deaths, assists, score_combat_moyen, economie_moyenne) VALUES
(1, 1, 3, 21, 15, 9, 245, 3800),
(2, 1, 2, 24, 17, 5, 278, 4100),
(3, 1, 4, 14, 18, 12, 185, 3500),
(4, 1, 1, 22, 17, 3, 260, 4200),
(5, 2, 1, 25, 19, 4, 289, 4300),
(6, 2, 6, 23, 16, 11, 271, 4050),
(8, 3, 7, 19, 12, 8, 252, 3950),
(9, 3, 8, 22, 14, 4, 268, 4400),
(10, 3, 4, 15, 13, 14, 210, 3600),
(7, 4, 1, 31, 20, 6, 312, 4650);

INSERT INTO utilisation_arme (id_participation, id_arme, nb_elimination, nb_tirs_tete) VALUES
(1, 5, 16, 7),
(1, 2, 5, 3),
(2, 4, 19, 9),
(4, 6, 12, 2),
(4, 4, 10, 4),
(5, 4, 20, 11),
(6, 5, 17, 6),
(7, 5, 14, 5),
(8, 6, 13, 3),
(10, 4, 24, 12);