
# ============================================================
# PROJECT: Clinical Trials Dashboard
# ============================================================
#
# DESCRIPTION:
# An introductory interactive Shiny application designed
# to demonstrate fundamental Shiny development concepts
# within a clinical trials context.
#
# FEATURES:
# 1. Interactive user input
# 2. Reactive greeting functionality
# 3. Treatment arm selection
# 4. Dynamic user interface
#
# TECHNOLOGIES:
# - R Programming
# - Shiny
#
# PROJECT TYPE: Portfolio / Learning Project
# VERSION: 1.0
# CREATED: 29 November 2026
#
# AUTHOR: Your Name
#
# ===========================================================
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


ui <- fluidPage(
  titlePanel("Clinical Trials Dashboard"),
  
  sidebarLayout(
    sidebarPanel(
      textInput("name", "Enter your name:", "Eric Anjeo"),
      selectInput("treatment", "Select Treatment Arm:",
                  choices = c("Placebo", "Drug A", "Drug B")
      )
    ),
    
    mainPanel(
      h2("Welcome!"),
      textOutput("greeting"),
      h3("Selected Treatment Arm"),
      textOutput("selected_treatment")
    )
  )
)

server <- function(input, output) {
  
  output$greeting <- renderText({
    paste("Hello", input$name, 
          "! Welcome to R Shiny.")
  })
  
  output$selected_treatment <- renderText({
    paste("You selected:", input$treatment)
  })
}

shinyApp(
  ui = ui,
  server = server,
  options = list(
    launch.browser = TRUE
  )
)