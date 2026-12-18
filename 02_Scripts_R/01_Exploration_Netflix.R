# ==================================================
# PROJET : NETFLIX USERS DATABASE
# Auteur : Eric Koudjina
# Objectif : Exploration et analyse des utilisateurs
# ==================================================


# ==================================
# 1. CHARGEMENT DES BIBLIOTHEQUES
# ==================================

library(dplyr)


# ==================================
# 2. IMPORTATION DES DONNEES
# ==================================

netflix <- read.csv(file.choose())


# ==================================
# 3. EXPLORATION INITIALE
# ==================================

head(netflix)

str(netflix)

summary(netflix)

nrow(netflix)

ncol(netflix)

names(netflix)


# ==================================
# 4. CONTROLE DE QUALITE
# ==================================

# Valeurs manquantes par colonne

colSums(is.na(netflix))

# Doublons complets

sum(duplicated(netflix))

# Doublons sur l'identifiant

sum(duplicated(netflix$user_id))


# ==================================
# 5. ANALYSE DES AGES
# ==================================

min(netflix$Age)

max(netflix$Age)

mean(netflix$Age)

summary(netflix$Age)


# ==================================
# 6. ANALYSE DU VISIONNEMENT
# ==================================

summary(netflix$Watch_Time_Hours)

mean(netflix$Watch_Time_Hours)

# Vérification des valeurs négatives

sum(netflix$Watch_Time_Hours < 0)


# ==================================
# 7. ANALYSE DES ABONNEMENTS
# ==================================

abonnements <- netflix %>%
  group_by(Subscription_Type) %>%
  summarise(
    Nombre_Utilisateurs = n(),
    .groups = "drop"
  ) %>%
  mutate(
    Pourcentage = round(
      Nombre_Utilisateurs /
        sum(Nombre_Utilisateurs) * 100,
      2
    )
  )

print(abonnements)


# ==================================
# 8. VISIONNEMENT PAR ABONNEMENT
# ==================================

visionnements_abonnements <- netflix %>%
  group_by(Subscription_Type) %>%
  summarise(
    Temps_Moyen = mean(Watch_Time_Hours),
    .groups = "drop"
  ) %>%
  arrange(desc(Temps_Moyen))

print(visionnements_abonnements)


# ==================================
# 9. ANALYSE DES PAYS
# ==================================

utilisateurs_pays <- netflix %>%
  count(Country, sort = TRUE)

print(utilisateurs_pays)


# ==================================
# 10. VISIONNEMENT PAR PAYS
# ==================================

visionnements_pays <- netflix %>%
  group_by(Country) %>%
  summarise(
    Nombre_Utilisateurs = n(),
    Temps_Moyen = round(
      mean(Watch_Time_Hours), 2
    ),
    .groups = "drop"
  ) %>%
  arrange(desc(Temps_Moyen))

print(visionnements_pays, n = Inf)


# ==================================
# 11. ANALYSE DES GENRES
# ==================================

genres <- netflix %>%
  count(Favorite_Genre, sort = TRUE)

print(genres)


# ==================================
# 12. GENRES PAR PAYS
# ==================================

genres_par_pays <- netflix %>%
  count(Country, Favorite_Genre) %>%
  arrange(Country, desc(n))

print(genres_par_pays)


# ==================================
# 13. GENRE DOMINANT PAR PAYS
# ==================================

genres_dominants <- netflix %>%
  count(Country, Favorite_Genre) %>%
  group_by(Country) %>%
  slice_max(
    order_by = n,
    n = 1,
    with_ties = FALSE
  ) %>%
  ungroup()

print(genres_dominants)

