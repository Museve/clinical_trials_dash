


# ==============================================================================
# PROJECT: Clinical Trials Dashboard
# AUTHOR: Eric Anjeo
# DESCRIPTION:
# Interactive dashboard for clinical trial data exploration,
# safety monitoring, and treatment-group summaries.
#
# TECHNOLOGY:
# R, Shiny, shinydashboard, dplyr, ggplot2
#
# VERSION: 1.0
# DATE: 01 December 2026
# ==============================================================================
####################installing required packages##########################
#install.packages("shiny")
#install.packages("shinydashboard")
#install.packages("ggplot2")
#install.packages("dplyr")
######################calling the library###############################
library(shiny)
library(shinydashboard)
library(ggplot2)
library(dplyr)


ui <- fluidPage(titlePanel("Clinical Trials Dashboard"),
                
                sidebarLayout(
                  sidebarPanel(
                    textInput("name", "Enter your name:", "Eric Anjeo"),
                    selectInput(
                      "treatment",
                      "Select Treatment Arm:",
                      choices = c("Placebo", "Drug A", "Drug B")
                    ),
                    actionButton(
                      inputId =
                        "run_analysis",
                      label = "Generate Analysis",
                      icon = icon("play")
                    ),
                    textOutput("analysis_result")
                  ),
                  
                  mainPanel(
                    h2("Welcome!"),
                    textOutput("greeting"),
                    h3("Selected Treatment Arm"),
                    textOutput("selected_treatment")
                  )
                ))

server <- function(input, output) {
  observeEvent(input$run_analysis, {
    output$analysis_result <- renderText({
      "Clinical trial analysis initiated successfully!"
      
    })
    
    observe({
      
      cat("Selected treatment:",
          input$treatment, "\n")
      
    })
    
  })
  output$greeting <- renderText({
    paste("Hello", input$name, "! Welcome to R Shiny.")
  })
  
  output$selected_treatment <- renderText({
    paste("You selected:", input$treatment)
  })
}

shinyApp(
  ui = ui,
  server = server,
  options = list(launch.browser = TRUE)
)