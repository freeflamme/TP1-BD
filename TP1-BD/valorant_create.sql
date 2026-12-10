DROP TABLE IF EXISTS utilisation_arme CASCADE;
DROP TABLE IF EXISTS participation_match CASCADE;
DROP TABLE IF EXISTS membre_equipe CASCADE;
DROP TABLE IF EXISTS manche CASCADE;
DROP TABLE IF EXISTS match CASCADE;
DROP TABLE IF EXISTS arme CASCADE;
DROP TABLE IF EXISTS agent CASCADE;
DROP TABLE IF EXISTS joueur CASCADE;
DROP TABLE IF EXISTS equipe CASCADE;
DROP TABLE IF EXISTS tournoi CASCADE;
DROP TABLE IF EXISTS carte CASCADE;

CREATE  TABLE carte (
    id_carte SERIAL PRIMARY KEY,
    nom_carte VARCHAR(40) NOT NULL UNIQUE,
    localisation VARCHAR(80) NOT NULL,
    est_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE tournoi (
    id_tournoi SERIAL PRIMARY KEY,
    nom_tournoi VARCHAR(120) NOT NULL UNIQUE,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    cashprize NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT chk_tournois_dates CHECK ( date_fin >= date_debut),
    CONSTRAINT chk_tournois_cashprize CHECK ( cashprize >= 0 )
);

CREATE TABLE equipe (
    id_equipe SERIAL PRIMARY KEY ,
    nom_equipe VARCHAR(80) NOT NULL UNIQUE,
    tag_equipe VARCHAR(10) NOT NULL UNIQUE,
    date_creation DATE NOT NULL
);

CREATE TABLE joueur (
    id_joueur SERIAL PRIMARY KEY,
    pseudo VARCHAR(50) NOT NULL,
    tag VARCHAR(10) NOT NULL,
    region VARCHAR(10) NOT NULL,
    date_inscription DATE NOT NULL DEFAULT CURRENT_DATE,
    rang_actuel VARCHAR(30) NOT NULL,
    CONSTRAINT uq_joueur_riot_id UNIQUE (pseudo, tag),
    CONSTRAINT chk_joueur_region CHECK ( region IN (`NA`, `EU`, `AP`, `KR`, `BR`, `LATAM`))
);

CREATE TABLE agent (
    id_agent SERIAL PRIMARY KEY,
    nom_agent VARCHAR(40) NOT NULL UNIQUE,
    role VARCHAR(20) NOT NULL,
    date_sortie DATE NOT NULL,
    CONSTRAINT chk_agent_role CHECK ( role IN (`Duelliste`, `Controleur`, `Initiateur`, `Sentinelle`))
);

CREATE TABLE arme (
    id_arme SERIAL PRIMARY KEY,
    nom_arme VARCHAR(40) NOT NULL UNIQUE,
    categorie VARCHAR(25) NOT NULL,
    cout_credits INTEGER NOT NULL,
    degats_tete INTEGER NOT NULL,
    CONSTRAINT chk_arme_categorie CHECK ( categorie IN (`arme de poing`, `Pistolet-mitrailleur`, `Fusil d'assaut`, `Fusil de precision`, `Mitrailleuse`, `Fusil a pompe`)),
    CONSTRAINT chk_arme_cout CHECK ( cout_credits >= 0 ),
    CONSTRAINT chk_arme_degats CHECK ( degats_tete >= 0 )
);

CREATE TABLE match (
    id_match SERIAL PRIMARY KEY,
    id_carte INTEGER NOT NULL,
    id_tournoi INTEGER,
    id_equipe_a INTEGER NOT NULL,
    id_equipe_b INTEGER NOT NULL,
    date_match TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    duree_minute INTEGER NOT NULL,
    score_equipe_a INTEGER NOT NULL,
    score_equipe_b INTEGER NOT NULL,
    CONSTRAINT fk_match_carte FOREIGN KEY (id_carte) REFERENCES carte (id_carte) ON DELETE RESTRICT,
    CONSTRAINT fk_match_tournoi FOREIGN KEY (id_tournoi) REFERENCES tournoi (id_tournoi) ON DELETE SET NULL,
    CONSTRAINT fk_match_equipe_a FOREIGN KEY (id_equipe_a) REFERENCES equipe (id_equipe) ON DELETE RESTRICT,
    CONSTRAINT fk_match_equipe_b FOREIGN KEY (id_equipe_b) REFERENCES equipe (id_equipe) ON DELETE RESTRICT,
    CONSTRAINT chk_match_equipes_distinctes CHECK (id_equipe_a <> id_equipe_b),
    CONSTRAINT chk_match_duree CHECK (duree_minutes > 0),
    CONSTRAINT chk_match_scores CHECK (score_equipe_a >= 0 AND score_equipe_b >= 0)
);

CREATE TABLE manche (
    id_manche SERIAL PRIMARY KEY,
    id_match INTEGER NOT NULL,
    id_equipe_gagnante INTEGER NOT NULL,
    numero_manche INTEGER NOT NULL,
    condition_victoire VARCHAR(30) NOT NULL,
    cote_attaquant VARCHAR(10) NOT NULL,
    CONSTRAINT fk_manche_match FOREIGN KEY (id_match) REFERENCES match (id_match) ON DELETE CASCADE,
    CONSTRAINT fk_manche_equipe_gagnante FOREIGN KEY (id_equipe_gagnante) REFERENCES equipe (id_equipe) ON DELETE RESTRICT,
    CONSTRAINT uq_manche_numero_par_match UNIQUE (id_match, numero_manche),
    CONSTRAINT chk_manche_numero CHECK (numero_manche >= 1),
    CONSTRAINT chk_manche_condition CHECK (condition_victoire IN ('Elimination', 'Detonation du Spike', 'Désamorcage', 'Temps ecoulé')),
    CONSTRAINT chk_manche_cote CHECK (cote_attaquant IN ('Attaque', 'Défense'))
);

CREATE TABLE membre_equipe (
    id_joueur INTEGER NOT NULL,
    id_equipe INTEGER NOT NULL,
    date_entree DATE NOT NULL,
    date_sortie DATE,
    role_equipe VARCHAR(25) NOT NULL,
    CONSTRAINT pk_membre_equipe PRIMARY KEY (id_joueur, id_equipe, date_entree),
    CONSTRAINT fk_membre_joueur FOREIGN KEY (id_joueur) REFERENCES joueur (id_joueur) ON DELETE CASCADE,
    CONSTRAINT fk_membre_equipe FOREIGN KEY (id_equipe) REFERENCES equipe (id_equipe) ON DELETE CASCADE,
    CONSTRAINT chk_membre_dates CHECK ( date_sortie IS NULL OR date_sortie >= date_entree),
    CONSTRAINT chk_membre_role CHECK (role_equipe IN (`Capitaine`, `Titulaire`, `Remplacant`, Coach))
);

CREATE TABLE participation_match (
    id_participation SERIAL PRIMARY KEY,
    id_joueur INTEGER NOT NULL,
    id_match INTEGER NOT NULL,
    id_agent INTEGER NOT NULL,
    kills INTEGER NOT NULL DEFAULT 0,
    deaths INTEGER NOT NULL DEFAULT 0,
    assists INTEGER NOT NULL DEFAULT 0,
    score_combat_moyen INTEGER NOT NULL DEFAULT 0,
    economie_moyenne INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT fk_part_joueur FOREIGN KEY (id_joueur) REFERENCES joueur (id_joueur) ON DELETE CASCADE,
    CONSTRAINT fk_part_match FOREIGN KEY (id_match) REFERENCES match (id_match) ON DELETE CASCADE,
    CONSTRAINT fk_part_agent FOREIGN KEY (id_agent) REFERENCES agent (id_agent) ON DELETE RESTRICT,
    CONSTRAINT uq_participation_joueur_match UNIQUE (id_joueur, id_match),
    CONSTRAINT chk_part_kda CHECK ( kills >= 0 AND deaths >= 0 AND assists >= 0 ),
    CONSTRAINT chk_part_acs CHECK ( score_combat_moyen >= 0 ),
    CONSTRAINT chk_part_eco CHECK ( economie_moyenne>= 0 )
);

CREATE TABLE utilisation_arme (
    id_participation INTEGER NOT NULL,
    id_arme INTEGER NOT NULL,
    nb_elimination INTEGER NOT NULL DEFAULT 0,
    nb_tirs_tete INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT pk_utilisation_arme PRIMARY KEY (id_participation, id_arme),
    CONSTRAINT fk_util_participation FOREIGN KEY (id_participation) REFERENCES participation_match (id_participation) ON DELETE CASCADE,
    CONSTRAINT fk_util_arme FOREIGN KEY (id_arme) REFERENCES arme (id_arme) ON DELETE RESTRICT,
    CONSTRAINT chk_util_elimination CHECK ( nb_elimination >= 0 ),
    CONSTRAINT chk_util_headshots CHECK ( nb_tirs_tete >= 0 AND nb_tirs_tete <= nb_elimination )
);

CREATE INDEX idx_match_carte ON match (id_carte);
CREATE INDEX idx_match_tournoi ON match (id_tournoi);
CREATE INDEX idx_match_equipe_a ON match (id_equipe_a);
CREATE INDEX idx_match_equipe_b ON match (id_match_b);
CREATE INDEX idx_manche_match ON manche (id_match);
CREATE INDEX idx_manche_equipe_gagnante On manche (id_equipe_gagnante);
CREATE INDEX idx_part_match ON participation_match (id_match);
CREATE INDEX idx_part_joueur ON participation_match (id_joueur);
CREATE INDEX idx_part_agent On participation_match (id_agent);