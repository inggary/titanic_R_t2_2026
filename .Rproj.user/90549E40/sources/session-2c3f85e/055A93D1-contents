source("src/carga_datos/carga_datos.R")

modelo_titanic <- glm(
  Survived_num ~ Pclass + Sex + Age + Fare + SibSp + Parch,
  data = titanic_modelo,
  family = binomial
)
