titanic <- read.csv("data/titanic.csv")

titanic_limpio <- titanic |>
  mutate(
    Survived = factor(
      Survived,
      levels = c(0, 1),
      labels = c("No sobrevivió", "Sobrevivió")
    ),
    Pclass = factor(
      Pclass,
      levels = c(1, 2, 3),
      labels = c("Primera clase", "Segunda clase", "Tercera clase")
    ),
    Sex = factor(
      Sex,
      levels = c("male", "female"),
      labels = c("Hombre", "Mujer")
    ),
    Embarked = factor(Embarked)
  ) |>
  filter(!is.na(Age), !is.na(Fare), !is.na(Embarked))


titanic_modelo <- titanic |>
  mutate(
    Survived_num = Survived,
    Pclass = factor(Pclass),
    Sex = factor(Sex),
    Embarked = factor(Embarked)
  ) |>
  filter(!is.na(Age), !is.na(Fare), !is.na(Embarked))