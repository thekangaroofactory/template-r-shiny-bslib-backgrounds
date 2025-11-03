

# -- dependencies
library(shiny)
library(bslib)


# -- define app theme
app_theme <- bs_theme(
  version = 5,
  bg = "#2d3037",
  fg = "#ececec",
  primary = "#c09f7f",
  secondary = "#ececec",
  base_font = font_google("Quicksand"))


# -- Define UI for the application
ui <- page_navbar(
  
  # -- parameters
  title = "R Shiny Template",
  theme = app_theme,
  fillable = FALSE,
  footer = p(style = "font-size:9pt;margin-top:30px", "© 2025 thekangaroofactory / Philippe Peret"),
  
  # -- css
  header = tags$head(
    tags$link(rel = "stylesheet", type = "text/css", href = "./theme.css")),
  
  # -- first panel
  nav_panel(
    title = "Home",
    
    h1("How to customize", span(class = "text-primary", "{bslib}"), "backgrounds"),
    
    p("The bslib package is great to create awesome applications & dashboards without spending too much time on the HTML side.", br(),
      "To make them look even better, you will often want to add background colors or gradients to the components (cards & boxes)."),
    
    layout_columns(
      col_widths = c(3,3),
      card(
        class = "my-bg-gradient",
        card_header("Card"),
        p("This is the card body.")),
      value_box(
        class = "my-bg-gradient",
        title = ("Value box"),
        value = Sys.Date())),
    
    
    h2("Reminder"),
    p("Bslib has great documentation pages about global theming as well as bootstrap options.", br(),
      "I encourage you to have a look at them."),
    p("Link to {bslib} documentation:", br(),
      tags$a(href = "https://rstudio.github.io/bslib/articles/theming/index.html", "theming")),
    
    h2("Summary"),
    p("This template goes through two options:"),
    tags$ul(
      tags$li("the bootstrap way"),
      tags$li("the css / do-it-yourself way"))
    
    ),
  
  # -- first panel
  nav_panel(
    title = "Bootstrap",
    
    # -- intro
    h2("The", span(class = "text-primary", "bootstrap"), "way"),
    p("Bootstrap provides utility classes that can be used to customize any HTML component.", br(),
      "Background classes are named", span(class = "text-primary", "bg-*"), "(ex:", span(class = "fst-italic", "bg-primary, bg-warning, bg-light)")),
    p("An advantage of using bootstrap utility classes is that the", span(class = "text-primary", "font"), "colors will automatically adapt to the background ones."),
    
    # -- examples
    h2("Examples"),
    layout_column_wrap(
      fill = F,
      
      # -- custom header
      card(
        card_header(class = "bg-primary", "Custom header background"),
        card_body(p("Bootstrap utility class", span(class = "text-primary", "bg-primary"), "is applied on the card header only."),
                  p("Classes like", span(class = "text-primary", "bg-success, bg-warning"), "and", span(class = "text-primary", "bg-danger"), "are great to highlight the status 
                  of the information inside the card."),
                  p("In the same way, the utility class could be applied at the card body level only."))),
      
      # -- custom card
      card(
        class = "bg-secondary",
        card_header("Custom card background"),
        card_body(p("Bootstrap utility class", span(class = "text-primary", "bg-secondary"), "is set at the card level."),
                  p("It's a good and easy way to highlight the content of a card compared to the page background."),
                  p("See how the font color has changed."))),
      
      # -- custom value box
      value_box(
        theme = "bg-purple",
        title = "Custom value box background",
        showcase = icon("calendar"),
        value = Sys.Date(),
        p(span(class = "text-primary", "bg-purple"), "is set as backgound"))),
    
    # -- gradients
    h2("Gradient backgrounds"),
    p("Bootstrap also has gradient utility classes (ex:", span(class = "text-primary", "bg-gradient-warning"),") that are turned OFF by default!", br(),
      "See the links below to read the documentation."),
    
    # -- links
    h2("Useful links"),
    tags$ul(
      tags$li("bslib documentation:",
              tags$a(href = "https://rstudio.github.io/bslib/articles/utility-classes/index.html#add-background-color", 
                     "utility-classes")),
      tags$li("bootstrap documentation:",
              tags$a(href = "https://getbootstrap.com/docs/4.0/utilities/colors/#background-color", 
                     "background-color")),
      tags$li("bootstrap documentation:",
              tags$a(href = "https://getbootstrap.com/docs/4.0/utilities/colors/#background-gradient", 
                     "background-gradient")))),
  
  
  # -- second panel
  nav_panel(
    title = "CSS",
    
    # -- intro
    h2("The", span(class = "text-primary", "DIY"), "way"),
    p("Bootstrap is great whenever you want to quickly customize theme with default colors.", br(),
      "But in some cases, you want to go beyond defaults and give a bit more depth to your app look & feel."),
    
    # -- css
    h2("CSS"),
    p("That's when css comes into play. But don't worry, there is no need to be a css expert here!", br(),
      "You can easily create nice backgrounds with a few lines of code and even use online tools (see links below) to generate it."),
    p("The process is as follows:"),
    tags$ul(
      tags$li("create a css file to define custom class"),
      tags$li("include the css file to the app ui"),
      tags$li("apply the custom class to a component")),
    
    # -- examples
    h2("Examples"),
    layout_column_wrap(
      fill = F,
      
      card(
        class = "my-bg-gradient",
        card_header("Custom card background"),
        p("The custom CSS class", span(class = "fst-italic, fw-bold", "my-bg-gradient"), "is applied at the card level.")),
      
      # -- custom value box
      value_box(
        class = "my-bg-gradient",
        theme = value_box_theme(fg = "#2d3037"),
        title = "Custom value box background",
        showcase = icon(style = "color: #000;", "calendar"),
        value = Sys.Date(),
        p(span(class = "fst-italic, fw-bold", "my-bg-gradient"), "is set as class for the box"))),
      
    p("Note that this is somewhat contrary to the spirit of Bootstrap.", br(),
      "Which explains that font colors won't automacally adapt to the background. 
      So you may need to set the font color in your custom css class too.", br(),
      "For value boxes, text color is managed in a specific way, so you need to use the theme attribute 
      to set fg value in case you are not happy with the result."),
    
    # -- links
    h2("Useful links"),
    tags$ul(
      
      tags$li("Shiny documentation:",
              tags$a(href = " https://shiny.posit.co/r/articles/build/css/", 
                     "Using custom CSS in your app")),
      tags$li("Generate css gradient code:",
              tags$a(href = "https://cssgradient.io/", 
                     "cssgradient")),
      tags$li("Pick your colors!",
              tags$a(href = "https://htmlcolorcodes.com/", 
                     "HTML color codes")),
      tags$li("To understand css gradients:",
              tags$a(href = "https://www.w3schools.com/css/css3_gradients.asp", 
                     "w3schools"))))
  
)


# -- Define server logic for the application
server <- function(input, output) {
  
  # -- awesome code goes here
  
}


# -- Run the application 
shinyApp(ui = ui, server = server)
