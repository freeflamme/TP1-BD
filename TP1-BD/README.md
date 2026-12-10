La base de donner est sur le jeux video Valorant qui est un shooter strategique ent 5 vs 5 

fonctionaliter supporter :
Gestion des joueurs et des équipes : Suivi des comptes joueurs (pseudo, tag, région, rang compétitif) ainsi que de leur appartenance historique et actuelle à des équipes (rôle au sein de l'équipe, dates d'entrée et de sortie).
Organisation de tournois :
Enregistrement des compétitions officielles ou communautaires avec leurs dates et leur cagnotte (*cashprize*).
Suivi détaillé des matchs et des manches : Enregistrement des affrontements entre deux équipes sur une carte donnée, incluant le score final, la durée et le détail de chaque manche (round) : équipe gagnante, camp (Attaque/Défense) et condition de victoire (élimination, détonation ou désamorçage du Spike, temps écoulé).

principale entiter et association

Joueur: represente en joueur inscrit
Equipe: represente l`equipe
Tournois: represente le tournois
Carte: represente les carte (maps) du jeux
Agent: represente les perssonage jouable, classer par role
Arme: represente les arme dissponible
Match: represente la rencontre entre les deux equipe
Manche:represente un round dans le match

@startuml
hide circle
hide empty methods
skinparam classAttributeIconSize 0
skinparam linetype ortho

class Joueur {
id_joueur : Entier
pseudo : Texte
tag : texte
region : Texte
date_inscription : Date
rang_actuel : Texte
}

class Equipe {
id_equipe : Entier
nom_equipe : Texte
tag_equipe : Texte
date_creation : Date
}

class Tournoi {
  id_tournoi : Entier
  nom_tournoi : Texte
  date_debut : Date
  date_fin : Date
  cashprize : Décimal
}

class Carte {
  id_carte : Entier
  nom_carte : Texte
  localisation : Texte
  est_active : Booléen
}

class Agent {
  id_agent : Entier
  nom_agent : Texte
  role : Texte
  date_sortie : Date
}

class Arme {
  id_arme : Entier
  nom_arme : Texte
  categorie : Texte
  cout_credits : Entier
  degats_tete : Entier
}

class Match {
  id_match : Entier
  date_match : DateHeure
  duree_minutes : Entier
  score_equipe_a : Entier
  score_equipe_b : Entier
}

class Manche {
  id_manche : Entier
  numero_manche : Entier
  condition_victoire : Texte
  cote_attaquant : Texte
}

class Membre_Equipe {
  date_entree : Date
  date_sortie : Date
  role_equipe : Texte
}

class Participation_Match {
  kills : Entier
  deaths : Entier
  assists : Entier
  score_combat_moyen : Entier
  economie_moyenne : Entier
}

class Utilisation_Arme {
  nb_eliminations : Entier
  nb_tirs_tete : Entier
}

Joueur "0..*" -- "0..*" Equipe : appartient >
(Joueur, Equipe) .. Membre_Equipe

Tournoi "0..1" -- "0..*" Match : regroupe >
Carte "1" -- "0..*" Match : se déroule sur >

Equipe "1" -- "0..*" Match : participe (Équipe A) >
Equipe "1" -- "0..*" Match : participe (Équipe B) >

Match "1" *-- "13..*" Manche : est composé de >
Equipe "1" -- "0..*" Manche : remporte >

Joueur "1..*" -- "0..*" Match : joue dans >
Agent "1..*" -- "0..*" Match : est incarné dans >
(Joueur, Match) .. Participation_Match
Participation_Match "0..*" -- "1" Agent : utilise >

Participation_Match "0..*" -- "0..*" Arme : emploie >
(Participation_Match, Arme) .. Utilisation_Arme

@enduml
