# topic character string giving the topic
# page character string giving the new page

make_page <- function(topic, page){
  folder_names <- list.dirs(full.names = FALSE, recursive = FALSE)
  if ( !( topic %in% folder_names)) stop("topic does not exist")
  # check page doesn't already exist
  page <- gsub("\\.md$","",page)
  # needs to look over entire site for duplication
  all_pages <- list.files(recursive = TRUE) |>
    sub("(.*/)?(.*)\\.md$","\\2", x = _)
  if ( page %in% all_pages) stop("page already exists")
  file.copy(".template.md", file.path(topic, "pages", paste0(page,".md")))
}

# make_page("new","novel")
# make_page("Git","Git Basics")
# make_page("Git","cctu package")
# make_page("Git","Home")
# The preceding should fail, with the one below working
# make_page("Git","Deletion")


# topic character string giving the new topic
# pages character vector giving a list of  new pages

make_topic <- function(topic, pages){
  folder_names <- list.dirs(full.names = FALSE, recursive = FALSE)
  if ( topic %in% folder_names) stop("topic already exists")
  pages <- gsub("\\.md$","",pages)
  all_pages <- list.files(recursive = TRUE) |>
    sub("(.*/)?(.*)\\.md$","\\2", x = _)
  if ( any(pages %in% all_pages) ) stop("some of the pages already exist")

  dir.create(topic)
  file.copy(".template.md", file.path(topic,  paste0(topic,".md")))
  dir.create( file.path(topic,"pages"))

  for (page in pages) {
      file.copy(".template.md", file.path(topic, "pages", paste0(page,".md")))
    }

}

# make_topic("R")
# make_topic("CDISC")
# make_topic("CDISC", "Home")
# make_topic("CDISC", "Git")
# make_topic("CDISC", "Git Basics")
# The preceding should fail, with the one below working
# make_topic("CDISC", c("ADaM","pharmaverse"))

