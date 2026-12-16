# Analyse des utilisateurs Netflix avec R et Power BI

**Auteur : Éric Koudjina**

## Présentation du projet

Ce projet consiste à explorer, préparer, analyser et visualiser un jeu
de données de 25 000 utilisateurs Netflix provenant de Kaggle.

L'objectif est de développer des compétences pratiques en analyse de
données avec R et Power BI, tout en réalisant un projet professionnel
destiné à un portfolio.

Les analyses portent sur :

- La répartition des utilisateurs par type d'abonnement.
- Les caractéristiques démographiques des utilisateurs.
- Les préférences en matière de genres.
- La répartition géographique des utilisateurs.
- Les différences de temps de visionnement selon les abonnements et les pays.

## Technologies utilisées

| Technologie | Utilisation |
|---|---|
| R | Exploration et préparation des données |
| dplyr | Manipulation et transformation des données |
| ggplot2 | Création de graphiques statistiques |
| Power BI | Création de tableaux de bord interactifs |
| DAX | Calcul des indicateurs de performance |
| Power Query | Vérification des types et importation des données |

## Description du jeu de données

Le jeu de données Netflix Users Database provient de Kaggle.

### Caractéristiques

| Caractéristique | Valeur |
|---|---:|
| Nombre d'utilisateurs | 25 000 |
| Nombre de colonnes initiales | 8 |
| Nombre de pays | 10 |
| Types d'abonnement | 3 |
| Genres préférés | 7 |
| Valeurs manquantes détectées | 0 |
| Doublons complets détectés | 0 |
| Identifiants utilisateurs répétés | 0 |

### Variables disponibles

- `user_id` : identifiant unique de l'utilisateur.
- `Name` : nom de l'utilisateur.
- `Age` : âge de l'utilisateur.
- `Country` : pays.
- `Subscription_Type` : type d'abonnement.
- `Watch_Time_Hours` : durée de visionnement en heures.
- `Favorite_Genre` : genre préféré.
- `Last_Login` : date de dernière connexion.

Une neuvième colonne, `Groupe_Age`, a été créée avec R
afin de segmenter les utilisateurs selon leur âge.

## Préparation et contrôle de qualité des données

Les opérations suivantes ont été réalisées avec R :

1. Importation du fichier CSV.
2. Vérification des dimensions du jeu de données.
3. Identification des types de variables.
4. Recherche des valeurs manquantes.
5. Recherche des doublons complets.
6. Vérification de l'unicité des identifiants.
7. Vérification des plages d'âge.
8. Vérification des durées de visionnement négatives.
9. Création des groupes d'âge.
10. Exportation
