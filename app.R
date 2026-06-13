library(shiny)
library(tidyverse)

source("src/ui/page_principal.R")
source("src/server/server.R")

# Run the application 
shinyApp(ui = ui, server = server)
