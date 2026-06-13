
source("src/carga_datos/carga_datos.R")

dashboard_page <- sidebarLayout(
  sidebarPanel(
    
    selectInput(
      inputId = "sexo",
      label = "Sexo:",
      choices = c("Todos", levels(titanic_limpio$Sex))
    ),
    
    selectInput(
      inputId = "clase",
      label = "Clase del boleto:",
      choices = c("Todas", levels(titanic_limpio$Pclass))
    ),
    
    sliderInput(
      inputId = "edad",
      label = "Rango de edad:",
      min = floor(min(titanic_limpio$Age)),
      max = ceiling(max(titanic_limpio$Age)),
      value = c(0, 80)
    )
    
  ),
  
  mainPanel(
    fluidRow(
      column(
        width = 6,
        h3("Supervivencia por sexo"),
        plotOutput("grafico_sexo"),
      ),
      column(
        width = 6,
        h3("Supervivencia por clase"),
        plotOutput("grafico_clase"),
      )
    ),
    
    
    h3("Resumen"),
    tableOutput("resumen"),
    h3("Datos filtrados"),
    tableOutput("tabla")
  )
)
