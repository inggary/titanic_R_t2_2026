
calcular_supervivencia <- function(datos) {
  mean(datos$Survived == "Sobrevivió") * 100
}

resumen_pasajeros <- function(datos) {
  data.frame(
    Total_pasajeros = nrow(datos),
    Edad_promedio = round(mean(datos$Age, na.rm = TRUE), 2),
    Tarifa_promedio = round(mean(datos$Fare, na.rm = TRUE), 2),
    Supervivencia_porcentaje = round(calcular_supervivencia(datos), 2)
  )
}
