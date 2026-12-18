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

## Exécution du projet avec R

### Prérequis

- R
- RStudio
- Packages dplyr et ggplot2

### Installation des packages

```r
install.packages(c("dplyr", "ggplot2"))
```

### Ordre d'exécution

Les scripts doivent être exécutés dans cet ordre :

1. `01_Exploration_Netflix.R`
2. `03_Transformation_Netflix.R`
3. `05_Visualisation_Netflix.R`

Depuis le dossier principal du projet :

```r
source("02_Scripts_R/01_Exploration_Netflix.R")

source("02_Scripts_R/03_Transformation_Netflix.R")

source("02_Scripts_R/05_Visualisation_Netflix.R")
```

Le premier script demande de sélectionner le fichier CSV original.

Le deuxième prépare les données et crée la colonne Groupe_Age.

Le troisième génère quatre graphiques dans le dossier
`04_Visualisations`.

### Résultat attendu

- 25 000 lignes.
- 9 colonnes après transformation.
- Aucune valeur manquante.
- Quatre graphiques PNG.

### Remarque

Le fichier CSV original n'est pas redistribué dans ce dépôt.

Les utilisateurs doivent obtenir le dataset auprès de sa source
Kaggle, conformément aux conditions de réutilisation applicables.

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
10. Exportation des données préparées vers Power BI.

### Résultats des contrôles

Les contrôles effectués n'ont révélé aucune valeur manquante,
aucun doublon complet et aucun identifiant utilisateur répété.

Les âges observés sont compris entre 13 et 80 ans.

Les durées de visionnement sont comprises entre 0,12 et 999,99 heures.

Aucune durée négative n'a été détectée.

## Principaux résultats de l'analyse

### 1. Répartition des abonnements

L'analyse des 25 000 utilisateurs révèle :

| Abonnement | Utilisateurs | Pourcentage |
|---|---:|---:|
| Basic | 8 356 | 33,42 % |
| Premium | 8 402 | 33,61 % |
| Standard | 8 242 | 32,97 % |
| **Total** | **25 000** | **100 %** |

**Observation :**

Les trois types d'abonnement sont représentés de manière
relativement équilibrée.

L'abonnement Premium arrive légèrement en tête avec
8 402 utilisateurs.

### 2. Répartition géographique

Le jeu de données couvre 10 pays.

Les trois pays les plus représentés sont :

| Pays | Utilisateurs |
|---|---:|
| Royaume-Uni | 2 592 |
| Allemagne | 2 547 |
| Inde | 2 505 |

**Observation :**

Les effectifs sont relativement proches entre les pays.

Le Royaume-Uni possède le plus grand nombre d'utilisateurs
dans le jeu de données.

### 3. Profil démographique

| Indicateur | Résultat |
|---|---:|
| Âge minimum | 13 ans |
| Âge maximum | 80 ans |
| Âge moyen | 46,48 ans |
| Âge médian | 46 ans |

#### Répartition par groupe d'âge

| Groupe d'âge | Utilisateurs | Pourcentage |
|---|---:|---:|
| Moins de 18 ans | 1 813 | 7,25 % |
| 18-29 ans | 4 480 | 17,92 % |
| 30-44 ans | 5 447 | 21,79 % |
| 45-59 ans | 5 566 | 22,26 % |
| 60 ans et plus | 7 694 | 30,78 % |
| **Total** | **25 000** | **100 %** |

**Observation :**

Les utilisateurs de 60 ans et plus représentent le groupe
d'âge le plus important du jeu de données.

Ils constituent environ 30,78 % des utilisateurs.

### 4. Préférences de contenu

Les utilisateurs sont répartis entre sept genres préférés.

| Genre | Utilisateurs |
|---|---:|
| Horror | 3 654 |
| Documentary | 3 636 |
| Action | 3 589 |
| Romance | 3 572 |
| Comedy | 3 561 |
| Drama | 3 533 |
| Sci-Fi | 3 455 |

**Observation :**

Le genre Horror arrive en première position.

Cependant, les différences entre les genres restent relativement
faibles. Aucun genre ne domine fortement les préférences.

### 5. Analyse du visionnement

Le temps moyen de visionnement observé est de **500,47 heures**.

#### Temps moyen par abonnement

| Abonnement | Temps moyen |
|---|---:|
| Basic | 502,99 h |
| Premium | 501,41 h |
| Standard | 496,95 h |

**Observation :**

Les utilisateurs Basic présentent le temps moyen de visionnement
le plus élevé.

L'écart entre Basic et Standard est de 6,04 heures.

Ces différences sont descriptives et ne démontrent pas
une relation causale.

#### Temps moyen par pays

| Pays | Temps moyen |
|---|---:|
| Canada | 511,42 h |
| Australie | 508,21 h |
| France | 506,04 h |
| Brésil | 503,95 h |
| États-Unis | 501,36 h |
| Mexique | 496,49 h |
| Royaume-Uni | 496,07 h |
| Japon | 494,82 h |
| Allemagne | 494,57 h |
| Inde | 492,24 h |

**Observation :**

Le Canada présente le temps moyen de visionnement le plus élevé.

L'Inde présente le temps moyen le plus faible.

Les résultats concernent uniquement les observations
présentes dans ce jeu de données.

## Visualisations réalisées avec R

Dans le cadre de l'analyse exploratoire, quatre graphiques
ont été créés avec R et la bibliothèque ggplot2.

### 1. Répartition des abonnements

Ce graphique présente le nombre d'utilisateurs selon
les trois types d'abonnement Netflix.

![Répartition des abonnements](04_Visualisations/Abonnements_Netflix.png)

### 2. Répartition des utilisateurs par pays

Ce graphique compare les effectifs des utilisateurs
dans les dix pays du jeu de données.

![Utilisateurs par pays](04_Visualisations/Utilisateurs_Par_Pays.png)

### 3. Genres préférés

Ce graphique présente les sept genres préférés
des utilisateurs.

![Genres préférés](04_Visualisations/Genres_Preferes_Netflix.png)

### 4. Répartition par groupe d'âge

Ce graphique présente les cinq groupes d'âge
créés lors de la transformation des données avec R.

![Groupes d'âge](04_Visualisations/Utilisateurs_Par_Groupe_Age.png)

## Tableau de bord Power BI

Le rapport Power BI comprend trois pages interactives.

### 1. Vue d'ensemble

Cette page présente :

- Le nombre total d'utilisateurs.
- L'âge moyen.
- Le temps moyen de visionnement.
- Le nombre de pays représentés.
- La répartition des abonnements.
- La répartition des utilisateurs par pays.

![Vue d'ensemble](07_Captures_PowerBI/01_Vue_Ensemble.png)

### 2. Profil des utilisateurs

Cette page présente :

- La répartition des utilisateurs par groupe d'âge.
- Les genres préférés.
- Des filtres interactifs par pays et type d'abonnement.
- Un indicateur dynamique du nombre d'utilisateurs sélectionnés.

![Profil des utilisateurs](07_Captures_PowerBI/02_Profil_Utilisateurs.png)

### 3. Analyse du visionnement

Cette page présente :

- Le temps moyen de visionnement par abonnement.
- Le temps moyen de visionnement par pays.
- Des filtres interactifs.
- Un indicateur dynamique du temps moyen de visionnement.

![Analyse du visionnement](07_Captures_PowerBI/03_Analyse_Visionnement.png)

## Compétences démontrées

Ce projet met en pratique les compétences suivantes :

- Importation et exploration de données avec R.
- Contrôle de qualité des données.
- Manipulation de données avec dplyr.
- Création de variables avec mutate() et case_when().
- Agrégation avec group_by() et summarise().
- Visualisation avec ggplot2.
- Préparation des données pour Power BI.
- Création de mesures DAX.
- Conception de tableaux de bord interactifs.
- Documentation et présentation des résultats.


## Auteur

**Éric Koudjina**

Portfolio GitHub : [Lekid200](https://github.com/Lekid200)

Domaines d'intérêt :

- Analyse de données
- Nettoyage et transformation de données
- R
- SQL
- Power BI
- Power Query

Ce projet s'inscrit dans une démarche d'apprentissage pratique
et de développement d'un portfolio professionnel.

## Source et licence des données

Le jeu de données utilisé est :

**Netflix Users Database**

Auteur : smayanj

Source :
https://www.kaggle.com/datasets/smayanj/netflix-users-database

Licence : CC0 (domaine public).

Les données sont synthétiques et ne représentent pas
de véritables utilisateurs Netflix.

Le dataset peut être utilisé, modifié et redistribué
conformément à sa licence.

## Limites du jeu de données

Cette analyse repose sur un jeu de données obtenu sur Kaggle.
La documentation indique que Watch_Time_Hours représente
les heures visionnées au cours du dernier mois.

Cependant, certaines valeurs dépassent le nombre d'heures
physiquement possibles dans un mois.

Les analyses de visionnement doivent donc être considérées
comme des exercices statistiques sur des données synthétiques,
et non comme une représentation réelle des comportements Netflix.

Les résultats ne sont pas des statistiques officielles de Netflix.
