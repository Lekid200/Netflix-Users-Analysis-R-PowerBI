# =====================================================
# PROJET : NETFLIX USERS ANALYSIS
# Auteur : Eric Koudjina
# Script : 05_Visualisation_Netflix.R
#
# Objectif :
# Creer et exporter les graphiques du projet Netflix
# =====================================================


# 1. CHARGEMENT DES BIBLIOTHEQUES

library(dplyr)
library(ggplot2)


# 2. PREPARATION DU DOSSIER DE SORTIE

dossier_sortie <- "04_Visualisations"

dir.create(
  dossier_sortie,
  showWarnings = FALSE,
  recursive = TRUE
)


# 3. GRAPHIQUE DES ABONNEMENTS

graphique_abonnements <- ggplot(
  netflix,
  aes(x = Subscription_Type)
) +
  geom_bar(
    fill = "steelblue",
    width = 0.5
  ) +
  geom_text(
    stat = "count",
    aes(label = after_stat(count)),
    vjust = -0.5
  ) +
  labs(
    title = "Répartition des abonnements Netflix",
    x = "Type d'abonnement",
    y = "Nombre d'utilisateurs"
  ) +
  expand_limits(y = 9000) +
  theme_minimal()

print(graphique_abonnements)

ggsave(
  filename = file.path(
    dossier_sortie,
    "Abonnements_Netflix.png"
  ),
  plot = graphique_abonnements,
  width = 10,
  height = 6,
  dpi = 300
)


# 4. GRAPHIQUE DES UTILISATEURS PAR PAYS

utilisateurs_pays <- netflix %>%
  count(
    Country,
    name = "Nombre_Utilisateurs"
  )

graphique_pays <- ggplot(
  utilisateurs_pays,
  aes(
    x = reorder(Country, Nombre_Utilisateurs),
    y = Nombre_Utilisateurs
  )
) +
  geom_col(
    fill = "steelblue",
    width = 0.6
  ) +
  geom_text(
    aes(label = Nombre_Utilisateurs),
    hjust = -0.2,
    size = 3.5
  ) +
  coord_flip() +
  expand_limits(y = 2800) +
  labs(
    title = "Répartition des utilisateurs Netflix par pays",
    x = "Pays",
    y = "Nombre d'utilisateurs"
  ) +
  theme_minimal()

print(graphique_pays)

ggsave(
  filename = file.path(
    dossier_sortie,
    "Utilisateurs_Par_Pays.png"
  ),
  plot = graphique_pays,
  width = 10,
  height = 6,
  dpi = 300
)


# 5. GRAPHIQUE DES GENRES PREFERES

utilisateurs_genres <- netflix %>%
  count(
    Favorite_Genre,
    name = "Nombre_Utilisateurs"
  )

graphique_genres <- ggplot(
  utilisateurs_genres,
  aes(
    x = reorder(Favorite_Genre, Nombre_Utilisateurs),
    y = Nombre_Utilisateurs
  )
) +
  geom_col(
    fill = "steelblue",
    width = 0.5
  ) +
  geom_text(
    aes(label = Nombre_Utilisateurs),
    hjust = -0.2,
    size = 3.5
  ) +
  coord_flip() +
  expand_limits(y = 4000) +
  labs(
    title = "Genres préférés des utilisateurs Netflix",
    x = "Genre",
    y = "Nombre d'utilisateurs"
  ) +
  theme_minimal()

print(graphique_genres)

ggsave(
  filename = file.path(
    dossier_sortie,
    "Genres_Preferes_Netflix.png"
  ),
  plot = graphique_genres,
  width = 10,
  height = 6,
  dpi = 300
)


# 6. GRAPHIQUE DES GROUPES D'AGE

# Verifier que la segmentation existe

# Vérifier si la colonne Groupe_Age existe
# Si elle n'existe pas, la créer

if (!"Groupe_Age" %in% names(netflix)) {
  
  netflix <- netflix %>%
    mutate(
      Groupe_Age = case_when(
        Age < 18 ~ "Moins de 18",
        Age < 30 ~ "18-29",
        Age < 45 ~ "30-44",
        Age < 60 ~ "45-59",
        TRUE ~ "60 ans et plus"
      )
    )
}

utilisateurs_age <- netflix %>%
  count(
    Groupe_Age,
    name = "Nombre_Utilisateurs"
  )

# Definir l'ordre chronologique des groupes

utilisateurs_age$Groupe_Age <- factor(
  utilisateurs_age$Groupe_Age,
  levels = c(
    "Moins de 18",
    "18-29",
    "30-44",
    "45-59",
    "60 ans et plus"
  )
)

graphique_age <- ggplot(
  utilisateurs_age,
  aes(
    x = Groupe_Age,
    y = Nombre_Utilisateurs
  )
) +
  geom_col(
    fill = "steelblue",
    width = 0.5
  ) +
  geom_text(
    aes(label = Nombre_Utilisateurs),
    vjust = -0.5,
    size = 3.5
  ) +
  expand_limits(y = 8500) +
  labs(
    title = "Répartition des utilisateurs Netflix par groupe d'âge",
    x = "Groupe d'âge",
    y = "Nombre d'utilisateurs"
  ) +
  theme_minimal()

print(graphique_age)

ggsave(
  filename = file.path(
    dossier_sortie,
    "Utilisateurs_Par_Groupe_Age.png"
  ),
  plot = graphique_age,
  width = 10,
  height = 6,
  dpi = 300
)


# 7. FIN DU SCRIPT


