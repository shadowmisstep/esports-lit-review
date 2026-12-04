library(tidyverse)
library(jsonlite)
library(cld2)

#import bibtex json file
body <- fromJSON("~/esports-lit-review/bibliography.json", flatten = TRUE)

#broad journal freq table
journalappear <- table(body$fields.journal)

#filtering for english only papers (some success)
bodylang <- cbind(body, detect_language(body$fields.title), detect_language(body$fields.keywords))

bodylang <-
  bodylang |>
  rename(abstract_lang = `detect_language(body$fields.abstract)`,
         keyword_lang = `detect_language(body$fields.keywords)`,
         title_lang = `detect_language(body$fields.title)`) 

bodylang_english <- 
  bodylang |>
  filter(title_lang == "en", keyword_lang == "en") |> 
  filter_out(abstract_lang != "en") |>
  filter_out(fields.journal == "Apunts. educació física i esports") |>
  filter_out(fields.journal == "Apunts : educación física y deportes")

#cleaning out keywords and creating corpus
keywords <- select(body, fields.keywords)
keywords |> separate_wider_delim(cols = fields.keywords, delim = " ; ", names_sep = "keyword", too_few = "align_start")
keywordmelt <- keywords |> pivot_longer(
  +     everything(),
  +     cols_vary = "slowest", values_drop_na = TRUE)
keywordfreq <- table(keywordmelt$value)

# creating a timeline of keywords to track over time
timeline <- select(bodylang_english, c("key", "fields.keywords", "fields.year"))
timeline <- timeline |> separate_wider_delim(cols = fields.year, delim = "-", names = c("year", "month", "date"), too_few = "align_start")

# to do:
## cleaning out the non-english papers (they still exist)
### filter(journalappear, journal != c("Apunts Educació Física i Esports", "Ciencia y deporte (Camagüey, Cuba)", "Revista de Educação Física (Rio de Janeiro. 1932)", "Apunts : educación física y deportes", "Apunts. educació física i esports", "E-motion (Huelva, Spain)", "E-balonmano.com", "Revista da educação física", "Lúdica pedagógica : medio de comunicación de la Facultad de Educación Física de la U.P.N", "Revista Intercontinental de Gestão Desportiva", "Revista de investigación en actividades acuáticas", "Materiales para la historia del deporte", "Educación física y deporte", "Conexões (Universidade Estadual de Campinas. Faculdade de Educação Física)", "Actividad física y deporte", "Journal of Korea Game Society", "Revista internacional de ciencias del deporte", "Sport TK (Internet)", "SosQuua : revista especializada en gastronomía", "Sportis (A Coruña)", "Revista de Psicología Aplicada al Deporte y al Ejercicio Físico (Online)", "Motricidade", "Teorìâ ta metodika fìzičnogo vihovannâ", "JOURNAL OF THE KOREA CONTENTS ASSOCIATION", "Movimento (Porto Alegre, Brazil)", "Procedia computer science", "Revista Tecnologia e Sociedade", "Sloboz͡h︡ansʹkyĭ naukovo-sportyvnyĭ visnyk", "Физическая культура. Спорт. Туризм. Двигательная рекреация", "Acta Universitatis Lodziensis. Folia sociologica"))
## dates + timelines, either for keywords and/or journals
## title freq tables + collocates?
## mostly just doing this via voyant sorry Rohan