library(shiny)
library(DBI)
library(RPostgres)
library(ggplot2)

con <- dbConnect(RPostgres::Postgres(),
                 dbname="epidemiologie",
                 host="postgres",
                 user="postgres",
                 password="password")

ui <- fluidPage(
  titlePanel("Dashboard Epidemiologie"),
  plotOutput("plot")
)

server <- function(input, output){
  
  output$plot <- renderPlot({
    data <- dbGetQuery(con, "SELECT * FROM cas_epidemio")
    
    ggplot(data, aes(x=date, y=cas)) +
      geom_line(color="blue")
  })
}

shinyApp(ui, server)
