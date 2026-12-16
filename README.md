Projet : Analyse des utilisateurs Netflix avec R et Power BI



Auteur : Éric Koudjina



Objectif du projet



Ce projet consiste à explorer, préparer, analyser et visualiser un jeu de données de 25 000 utilisateurs Netflix provenant de Kaggle.



L'objectif est de mieux comprendre :



La répartition des utilisateurs par type d'abonnement.

Les caractéristiques démographiques des utilisateurs.

Les préférences en matière de genres.

Les différences de temps de visionnement selon les abonnements et les pays.



Outils utilisés



R : exploration et préparation des données.

dplyr : manipulation et transformation.

ggplot2 : visualisations statistiques.

Power BI : création d'un tableau de bord interactif.

DAX : calcul des indicateurs.



Données



Le jeu de données contient initialement :



25 000 lignes.

8 colonnes.

10 pays.

3 types d'abonnement.

7 genres préférés.



Une colonne supplémentaire, Groupe\_Age, a été créée avec R.



Contrôles de qualité réalisés



Vérification des valeurs manquantes.

Recherche de doublons.

Vérification de l'unicité des identifiants.

Contrôle des plages d'âge.

Contrôle des durées de visionnement négatives.



Les contrôles effectués n'ont révélé aucune valeur manquante ni aucun doublon.







Principaux résultats de l'analyse

1\. Répartition des abonnements





L'analyse des 25 000 utilisateurs révèle :





Abonnement	Utilisateurs	Pourcentage

## Répartition des abonnements

| Abonnement | Utilisateurs | Pourcentage |
|---|---:|---:|
| Basic | 8 356 | 33,42 % |
| Premium | 8 402 | 33,61 % |
| Standard | 8 242 | 32,97 % |
| **Total** | **25 000** | **100 %** |





Observation : les trois abonnements sont représentés de manière relativement équilibrée. Premium arrive légèrement en tête.



2\. Répartition géographique



Le dataset couvre 10 pays.



Les trois pays les plus représentés sont :



Royaume-Uni : 2 592 utilisateurs.

Allemagne : 2 547 utilisateurs.

Inde : 2 505 utilisateurs.



Observation : les effectifs sont relativement proches entre les pays.



3\. Profil démographique



Âge minimum : 13 ans.

Âge maximum : 80 ans.

Âge moyen : 46,48 ans.

Groupe le plus représenté : 60 ans et plus (30,78 %).



4\. Préférences de contenu



Les trois genres les plus représentés sont :



Horror : 3 654 utilisateurs.

Documentary : 3 636 utilisateurs.

Action : 3 589 utilisateurs.



Observation : aucun genre ne domine fortement les préférences.



5\. Analyse du visionnement



Le temps moyen de visionnement est de 500,47 heures.



Par abonnement :



Abonnement	Moyenne

Basic	502,99 h

Premium	501,41 h

Standard	496,95 h



Observation : les différences entre les abonnements sont relativement faibles.



Par pays :



Canada : 511,42 h, moyenne la plus élevée.

Inde : 492,24 h, moyenne la plus faible.



Ces observations sont descriptives et ne démontrent pas de relation causale.





\## Tableau de bord Power BI



Le rapport Power BI comprend trois pages interactives.



\### 1. Vue d'ensemble



Cette page présente les principaux indicateurs,

la répartition des abonnements et des utilisateurs par pays.



!\[Vue d'ensemble](07\_Captures\_PowerBI/01\_Vue\_Ensemble.png)



\### 2. Profil des utilisateurs



Cette page présente la répartition des utilisateurs

par groupe d'âge et par genre préféré.



!\[Profil des utilisateurs](/07\_Captures\_PowerBI/02\_Profil\_Utilisateurs.png)



\### 3. Analyse du visionnement



Cette page compare les temps moyens de visionnement

selon les pays et les types d'abonnement.



!\[Analyse du visionnement](/07\_Captures\_PowerBI/03\_Analyse\_Visionnement.png)

