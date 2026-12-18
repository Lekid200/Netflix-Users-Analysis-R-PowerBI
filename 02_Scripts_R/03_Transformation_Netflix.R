# ==========================================
# PROJET NETFLIX
# Auteur : Eric Koudjina
# Script : 03_Transformation_Netflix.R
# ==========================================

library(dplyr)

# 1. Conversion de Last_Login en date

netflix$Last_Login <- as.Date(
  netflix$Last_Login,
  format = "%Y-%m-%d"
)

# 2. Création des groupes d'âge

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

# 3. Vérification des transformations

str(netflix)

dim(netflix)

sum(is.na(netflix$Last_Login))

table(netflix$Groupe_Age)

# 4. Exportation du fichier préparé


write.csv(
  netflix,
  file = "03_Donnees_Nettoyees/Netflix_Prepare.csv",
  row.names = FALSE,
  fileEncoding = "UTF-8"
)

message("Transformation terminée avec succès.")