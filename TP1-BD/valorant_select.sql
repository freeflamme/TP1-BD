SELECT j.id_joueur, j.pseudo, j.tag, j.region, j.rang_actuel, j.date_inscription
FROM joueur j
WHERE rang_actuel = 'Radiant'
ORDER BY j.date_inscription ASC, j.pseudo ASC;

SELECT m.id_match, m.date_match, c.nom_carte, ea.nom_equipe AS equipe_a, m.score_equipe_a, eb.nom_equipe AS equipe_b, m.score_equipe_b, m.duree_minute
FROM match m
INNER JOIN carte c ON m.id_carte = c.id_carte
INNER JOIN equipe ea ON m.id_equipe_a = ea.id_equipe
INNER JOIN equipe eb ON m.id_equipe_b = eb.id_equipe
ORDER BY m.date_match DESC;

SELECT a.id_arme, a.nom_arme, a.categorie, a.cout_credits, COALESCE(SUM(ua.nb_elimination), 0) AS total_eliminations
FROM arme a
LEFT JOIN utilisation_arme ua ON a.id_arme = ua.id_arme
GROUP BY a.id_arme, a.nom_arme, a.categorie, a.cout_credits
ORDER BY total_eliminations DESC, a.nom_arme ASC;

SELECT t.id_tournoi, t.nom_tournoi, t.cashprize, count(m.id_match) AS nb_matchs
    FROM match m
        RIGHT JOIN tournoi t ON m.id_tournoi = t.id_tournoi
        GROUP BY t.id_tournoi, t.nom_tournoi, t.cashprize
            ORDER BY t.cashprize DESC;

SELECT j.id_joueur, j.pseudo, j.region, COUNT(pm.id_participation) AS nb_participations, ROUND(AVG(pm.score_combat_moyen), 1) AS acs_moyen,
       SUM(pm.kills) AS total_kills, SUM(pm.deaths) AS total_deaths
FROM joueur j
INNER JOIN participation_match pm ON j.id_joueur = pm.id_match
GROUP BY j.id_joueur, j.pseudo, j.region
HAVING COUNT(pm.id_participation) >= 1 AND AVG(pm.score_combat_moyen) >= 220
ORDER BY acs_moyen DESC;

SELECT j.pseudo, j.tag, ag.nom_agent, pm.kills, pm.deaths, pm.score_combat_moyen
FROM participation_match pm
INNER JOIN joueur j ON pm.id_joueur = j.id_joueur
INNER JOIN agent ag ON pm.id_agent = ag.id_agent
WHERE pm.score_combat_moyen > (SELECT AVG(score_combat_moyen) FROM participation_match)
ORDER BY pm.score_combat_moyen DESC;

SELECT e.id_equipe, e.nom_equipe, e.tag_equipe, (SELECT COUNT(*) FROM manche mn WHERE mn.id_equipe_gagnante = e.id_equipe) AS manche_gangner
FROM equipe e
ORDER BY manche_gangner DESC, e.nom_equipe ASC;

SELECT ag.role, ag.nom_agent, j.pseudo, pm.score_combat_moyen, RANK() OVER (PARTITION BY ag.role ORDER BY pm.score_combat_moyen DESC ) AS rang_dans_role
FROM participation_match pm
INNER JOIN joueur j ON pm.id_joueur = j.id_joueur
INNER JOIN agent ag ON pm.id_agent = ag.id_agent
ORDER BY ag,role, rang_dans_role;

SELECT j.pseudo, e.nom_equipe, a.nom_arme, a.categorie, SUM(ua.nb_elimination) AS elimination, SUM(ua.nb_tirs_tete) AS tirs_tete,
       ROUND(SUM(ua.nb_tirs_tete)::NUMERIC / NULLIF(SUM(ua.nb_elimination), 0) * 100, 1) AS pourcentage_hs
FROM utilisation_arme ua
INNER JOIN participation_match pm ON ua.id_participation = pm.id_participation
INNER JOIN joueur j ON pm.id_joueur = j.id_joueur
INNER JOIN arme a ON ua.id_arme = a.id_arme
LEFT JOIN  membre_equipe me ON j.id_joueur = me.id_joueur AND me.date_sortie IS NULL
LEFT JOIN equipe e ON me.id_equipe = e.id_equipe
GROUP BY j.pseudo, e.nom_equipe, a.nom_arme, a.categorie
HAVING SUM(ua.nb_elimination) >= 10
ORDER BY pourcentage_hs DESC, elimination DESC;

WITH stats_joueurs AS (
    SELECT j.id_joueur, j.pseudo, j.region, ag.nom_agent, pm.kills, pm.deaths, pm.assists,
        ROUND((pm.kills + pm.assists)::NUMERIC / NULLIF(pm.deaths, 0), 2) AS kda_ratio,
        pm.economie_moyenne,
        ROUND(AVG(pm.economie_moyenne) OVER (), 0) AS eco_moyenne_globale
    FROM participation_match pm
    INNER JOIN joueur j ON pm.id_joueur = j.id_joueur
    INNER JOIN agent ag ON pm.id_agent = ag.id_agent
)SELECT pseudo, region, nom_agent, kills, deaths, assists, kda_ratio, economie_moyenne, (economie_moyenne - eco_moyenne_globale) AS ecart_eco_moyenne,
    DENSE_RANK() OVER (ORDER BY kda_ratio DESC) AS classement_kda
  FROM stats_joueurs
WHERE kda_ratio >= 1.20
ORDER BY classement_kda, pseudo;

SELECT
    c.nom_carte, count(mn.id_manche) AS total_manche_enregistrer,
    COUNT(mn.id_manche) FILTER ( WHERE mn.condition_victoire = 'Elimination') AS victoire_elimination,
    COUNT(mn.id_manche) FILTER ( WHERE mn.condition_victoire = 'Detonation du Spike') AS victoire_spike,
    COUNT(mn.id_manche) FILTER ( WHERE mn.condition_victoire = 'Desamorcage') AS Victoire_desamorcage,
    COUNT(mn.id_manche) FILTER ( WHERE mn.condition_victoire = 'Temps ecoule') AS victoire_temps
FROM carte c
LEFT JOIN match m ON c.id_carte = m.id_carte
LEFT JOIN manche mn ON m.id_match = mn.id_match
GROUP BY c.id_carte, c.nom_carte
ORDER BY total_manche_enregistrer DESC , c.nom_carte ASC;
