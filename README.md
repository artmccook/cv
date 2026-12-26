# My CV, built from scratch

Hi, I'm Ramón. This repo has the source of my CV.

I started with an R Markdown template, but I kept running into the same
problems: mixed fonts I couldn't control and text alignment I couldn't fix.
So I rebuilt it with plain Markdown for the content and one CSS file for the
look, and I export it to PDF. It's also my first project using Git and GitHub.

![Preview](preview.png)

## What's here

- `cv_data.Rmd`: the data analyst version, the first one I finished
- `cv.css`: all the styling (one font family, black text, nothing fancy)
- A computational biology version is coming next

## How to build it

You'll need R with `rmarkdown`, a Chromium-based browser (I use Brave) and the
Lato font (`sudo apt install fonts-lato`).

```r
rmarkdown::render("cv_data.Rmd")
```

```bash
brave-browser --headless --disable-gpu --no-pdf-header-footer \
  --print-to-pdf=cv_data.pdf cv_data.html
```

## Why I did it this way

- **One font and no colors**, so it prints cleanly and looks consistent.
- **Plain text structure**, with no tables or text boxes. Many companies run
  CVs through applicant tracking systems, so I check the PDF with
  `pdftotext cv_data.pdf -` to make sure the text comes out in the right order.
- **Content and style in separate files**, so changing the look never touches
  the words.

Feel free to borrow ideas from it.
