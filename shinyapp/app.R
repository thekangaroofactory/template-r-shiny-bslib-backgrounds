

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
  title = "R Shiny Tutorial",
  theme = app_theme,
  
  # -- css
  header = tags$head(
    tags$link(rel = "stylesheet", type = "text/css", href = "./theme.css")),
  
  # -- first panel
  nav_panel(
    title = "Home",
    
    h1("How to customize", span(class = "text-primary", "{bslib}"), "backgrounds"),
    
    h2("Reminder"),
    p("Bslib has great documentation pages about global theming as well as bootstrap options.", br(),
      "I encourage you to have a look at them."),
    p("Link to {bslib} documentation:", br(),
      tags$a(href = "https://rstudio.github.io/bslib/articles/theming/index.html", "theming"))),
  
  # -- first panel
  nav_panel(
    title = "Bootstrap",
    
    # -- intro
    h2("The bootstrap way"),
    p("Bootstrap provides utility classes that can be used to customize any HTML component.", br(),
      "Background classes are named 'bg-*' (ex: bg-primary, bg-warning, bg-light)"),
    p("An advantage of using bootstrap utility classes is that the font colors will automatically adapt to the background ones."),
    
    # -- examples
    h2("Examples"),
    layout_column_wrap(
      fill = F,
      
      # -- custom header
      card(
        fill = F,
        card_header(class = "bg-primary", "Custom header background"),
        card_body("Bootstrap utility class 'bg-primary' is applied on the card header only.", br(),
                  p("Classes like 'bg-success', 'bg-warning' and 'bg-danger' are great to highlight the status 
                  of the information inside the card."),
                  p("In the same way, the utility class could be applied at the card body level only."))),
      
      # -- custom card
      card(
        fill = F,
        class = "bg-secondary",
        card_header("Custom card background"),
        card_body("Bootstrap utility class 'bg-secondary' is applied at the card level.",
                  p("It's a good and easy way to highlight the content of a card compared to the page background."))),
      
      # -- custom value box
      value_box(
        fill = F,
        theme = "bg-purple",
        title = "Custom value box background",
        showcase = icon("calendar"),
        value = Sys.Date(),
        "'bg-purple' is set as backgound")),
    
    # -- gradients
    h2("Gradient backgrounds"),
    p("Bootstrap also has gradient utility classes (ex: 'bg-gradient-warning') that are turned OFF by default!", br(),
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
    h2("The DIY way"),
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
        "The custom CSS class 'my-bg-gradient' is applied at the card level."),
      
      # -- custom value box
      value_box(
        fill = F,
        class = "my-bg-gradient",
        theme = value_box_theme(fg = "#2d3037"),
        title = "Custom value box background",
        showcase = icon("calendar"),
        value = Sys.Date(),
        "'my-bg-gradient' is set as class for the box")),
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
