#
# This is a Shiny web application. You can run the application by clicking
# the 'Run App' button above.

# This app takes a csv file and runs a data quality check on it.
# Find out more about building applications with Shiny here:
#
#    http://shiny.rstudio.com/
#

library(shiny)
library(tidyverse)
library(skimr)
library(magrittr)
library(data.validator)
library(DT)
library(dplyr)
library(tidyr)
library(glue)
library(leaflet)
library(htmltools)

#set path for export
#file output path
outpath <- "//office.ads.gvsu.edu/dfs/Philanthropy-Data/PROJECTS/Active/DATA QUALITY AA/4. Deliverables/Reports/Final/dataqualityexportsforjeff/"


# Define UI
ui <- fluidPage(
  titlePanel("Data Quality Checker"),
  
  sidebarLayout(
    sidebarPanel(
      fileInput("file", "Upload CSV File"),
      actionButton("check", "Check Data Quality")
    ),
    
    mainPanel(
      h4("Data Summary"),
      verbatimTextOutput("summary"),
      h4("Missing Values"),
      verbatimTextOutput("missing"),
      h4("Data Types"),
      verbatimTextOutput("datatypes")
    )
  )
)

# Define server logic
server <- function(input, output) {
  
  data <- reactive({
    req(input$file)
    read.csv(input$file$datapath)
  })
  
  output$summary <- renderPrint({
    summary(data())
  })
  
  output$missing <- renderPrint({
    missing_count <- colSums(is.na(data()))
    missing_count[missing_count > 0]
  })
  
  output$datatypes <- renderPrint({
    sapply(data(), class)
  })
  
}

# Run the application
shinyApp(ui = ui, server = server)
