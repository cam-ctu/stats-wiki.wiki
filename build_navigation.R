#create _footer
# go through each sub folder and put in a link
# file links replaces spaces with "-"
# rule to exclude non-page folders?
if ( Sys.getenv("GITHUB_ACTIONS") ) { setwd("wiki")}
folder_names <- list.dirs(full.names = FALSE, recursive = FALSE)
folder_names <- folder_names[!startsWith(folder_names, ".")]
folder_names <- folder_names[!startsWith(folder_names, "_")]
links <- gsub(" ","-",folder_names)
footer <- paste0(c( "[Home](home)", paste0("[",folder_names,"](",links,")")), collapse = " | ")
writeLines(footer,"_Footer.md")

# Create home _sidebar. Link to each sub folder
sidebar <-  paste0(" * [",folder_names,"](",links,")")
writeLines(sidebar, "_Sidebar.md")

# Within each sub folder new _sidebar for each page within ./pages
for (folder in folder_names) {
  pages <- list.files(path = file.path(folder,"pages"))
  text <- gsub(".md","", pages)
  links <-  gsub(" ","-", text)
  sidebar <-  paste0(" * [",text,"](",links,")")
  writeLines(sidebar, file.path(folder,"_Sidebar.md"))
}



