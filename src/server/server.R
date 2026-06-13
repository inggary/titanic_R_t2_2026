source("src/carga_datos/carga_datos.R")
source("src/function/funciones.R")
source("src/models/model.R")

# la logica, servidor
server <- function(input, output) {
  
  datos_filtrados <- reactive({
    datos <- titanic_limpio
    
    if (input$sexo != "Todos") {
      datos <- datos |> filter(Sex == input$sexo)
    }
    
    if (input$clase != "Todas") {
      datos <- datos |> filter(Pclass == input$clase)
    }
    
    datos <- datos |>
      filter(Age >= input$edad[1], Age <= input$edad[2])
    
    datos
  })
  
  output$resumen <- renderTable({
    resumen_pasajeros(datos_filtrados())
  })
  
  output$tabla <- renderTable({datos_filtrados()})
  
  output$grafico_sexo <- renderPlot({
    datos_filtrados() |>
      ggplot(aes(x = Sex, fill = Survived)) +
      geom_bar(position = "fill") +
      labs(
        title = "Supervivencia por sexo",
        x = "Sexo",
        y = "Proporción",
        fill = "Resultado"
      ) +
      theme_minimal()
  })
  
  output$grafico_clase <- renderPlot({
    datos_filtrados() |>
      ggplot(aes(x = Pclass, fill = Survived)) +
      geom_bar(position = "fill") +
      labs(
        title = "Supervivencia por clase del boleto",
        x = "Clase",
        y = "Proporción",
        fill = "Resultado"
      ) +
      theme_minimal()
  })
  
  observeEvent(input$predecir, {
    
    nueva_persona <- data.frame(
      Pclass = factor(
        input$nueva_clase,
        levels = c("Primera clase", "Segunda clase", "Tercera clase"),
        labels = c(1, 2, 3)
      ),
      Sex = factor(
        input$nuevo_sexo,
        levels = c("Hombre", "Mujer"),
        labels = c("male", "female")
      ),
      Age = input$nueva_edad,
      Fare = input$nueva_tarifa,
      SibSp = input$nuevos_hermanos_pareja,
      Parch = input$nuevos_padres_hijos
    )
    
    probabilidad <- predict(
      modelo_titanic,
      newdata = nueva_persona,
      type = "response"
    )
    
    output$resultado_prediccion <- renderText({
      if (probabilidad >= 0.5) {
        "Predicción: Sobreviviría"
      } else {
        "Predicción: No sobreviviría"
      }
    })
    
    output$probabilidad_prediccion <- renderText({
      paste("Probabilidad estimada de supervivencia:", round(probabilidad * 100, 2), "%")
    })
  })
  
}
