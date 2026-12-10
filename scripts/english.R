library(tidyverse)

head(bodylang)

bodylang <-
  bodylang |>
  rename(abstract_lang = `detect_language(body$fields.abstract)`,
         keyword_lang = `detect_language(body$fields.keywords)`,
         title_lang = `detect_language(body$fields.title)`) 

bodylang_english <- 
  bodylang |>
  filter(title_lang == "en", keyword_lang == "en", abstract_lang =="en")

