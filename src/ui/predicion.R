
prediccion_page <- sidebarLayout(
  sidebarPanel(
    numericInput("nueva_edad", "Edad de la persona:", value = 25, min = 0, max = 100),
    selectInput("nuevo_sexo", "Sexo:", choices = c("Hombre", "Mujer")),
    selectInput("nueva_clase", "Clase del boleto:", choices = c("Primera clase", "Segunda clase", "Tercera clase")),
    numericInput("nueva_tarifa", "Precio aproximado del boleto:", value = 30, min = 0),
    numericInput("nuevos_hermanos_pareja", "Hermanos o pareja a bordo:", value = 0, min = 0),
    numericInput("nuevos_padres_hijos", "Padres o hijos a bordo:", value = 0, min = 0),
    actionButton("predecir", "Predecir supervivencia")
  ),
  mainPanel(
    h3("Resultado de la predicción"),
    textOutput("resultado_prediccion"),
    textOutput("probabilidad_prediccion")
  )
)