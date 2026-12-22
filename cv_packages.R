install.packages('tinytex')
install.packages('pagedown')

pagedown::chrome_print(
  "cv.html",
  output  = "cv.pdf",
  browser = "/usr/bin/brave-browser"
)
