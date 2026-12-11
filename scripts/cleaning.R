library(tidyverse)
library(jsonlite)
library(cld2)

#import bibtex json file
body <- fromJSON("~/esports-lit-review/data/bibliography.json", flatten = TRUE)

#broad journal freq table
journalappear <- table(body$fields.journal)

#filtering for english only papers (some success)
bodylang <- cbind(body, detect_language(body$fields.abstract), 
                  detect_language(body$fields.title), 
                  detect_language(body$fields.keywords))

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

corpus <- 
  bodylang_english |> 
  select(!(authors)) |>
  as.data.frame()

write.csv(corpus, "~/esports-lit-review/data/english_corpus.csv")

#broad journal freq table english only
journalappear <- table(bodylang_english$fields.journal)
journalappear <- sort(journalappear, decreasing = TRUE)
journalappear <- as.data.frame(journalappear) |> 
  rename(journal = `Var1`,
          count = `Freq`)

write.csv(journalappear, "~/esports-lit-review/data/journal_frequency.csv")

#cleaning out keywords and creating corpus
keywords <- select(bodylang_english, fields.keywords)
keywords <- keywords |> separate_wider_delim(cols = fields.keywords, 
                                             delim = " ; ", 
                                             names_sep = "keyword", 
                                             too_few = "align_start")
keywordmelt <- keywords |> pivot_longer(everything(), 
                                        cols_vary = "slowest",
                                        values_drop_na = TRUE)

# sort keyword by general frequency
keywordfreq <- table(keywordmelt$value)
# keywordfreq <- sort(keywordfreq, decreasing = TRUE)
keywordfreq <- as.data.frame(keywordfreq) |> 
  rename(keyword = `Var1`,
         count = `Freq`)

#keywords that aren't just fields
topics <- keywordfreq |>
  filter_out(keyword == "Social Sciences" | 
               keyword == "Science & Technology" | 
               keyword == "Life Sciences & Biomedicine" | 
               keyword == "Psychology" | 
               keyword == "Hospitality Leisure Sport & Tourism" | 
               keyword == "Sport Sciences" | 
               keyword == "Business & Economics" | 
               keyword == "Computer Science" | 
               keyword == "Psychology Multidisciplinary" | 
               keyword == "Sociology"|
               keyword == "Engineering" |
               keyword == "Social Sciences - Other Topics" |
               keyword == "Physiology" |
               keyword == "Psychology Applied" |
               keyword == "Esports" | keyword == "esports" | keyword == "eSports")

write.csv(topics, "~/esports-lit-review/data/topic_frequency.csv")

# creating a timeline of keywords to track over time
timeline <- select(bodylang_english, c("key", "fields.year", "fields.journal", "fields.keywords"))
timeline <- timeline |> separate_wider_delim(cols = fields.year, 
                                             delim = "-", names = c("year", "month", "date"), 
                                             too_few = "align_start")
yearly <- table(timeline$year) # general annual # of publications
timekey <- timeline |> separate_wider_delim(cols = fields.keywords, 
                                            delim = " ; ", 
                                            names_sep = "keyword", 
                                            too_few = "align_start")

write.csv(timeline, "~/esports-lit-review/data/timeline.csv")

#creating a dataset that tracks keyword appearance by year
timekey1 <- timekey |> pivot_longer(cols = starts_with("fields.keywordskeyword"), 
                                    values_to = "keyword", 
                                    values_drop_na = TRUE) |> 
  select(c("year", "keyword"))

field <- timekey1 |> filter(keyword == "Social Sciences" | 
                              keyword == "Science & Technology" | 
                              keyword == "Life Sciences & Biomedicine" | 
                              keyword == "Psychology" | 
                              keyword == "Hospitality Leisure Sport & Tourism" | 
                              keyword == "Sport Sciences" | 
                              keyword == "Business & Economics" | 
                              keyword == "Computer Science" | 
                              keyword == "Psychology Multidisciplinary" | 
                              keyword == "Sociology"|
                              keyword == "Engineering" |
                              keyword == "Social Sciences - Other Topics" |
                              keyword == "Physiology" |
                              keyword == "Psychology Applied")
fieldstrend <- table(field$year, field$keyword) 
fieldstrend <- as.data.frame(fieldstrend) |> 
  rename(year = `Var1`, topic = `Var2`, count = `Freq`) |> 
  group_by(year) |> 
  mutate(percent = count/sum(count))

topicstrend <- table(timekey1$year, timekey1$keyword)
topicstrend <- topicstrend |>
  as.data.frame() |>
  rename(year = `Var1`, keyword = `Var2`, count = `Freq`) |> 
  filter(keyword == "Computer & video games" | 
               keyword == "Technology" | 
               keyword == "Humans" | 
               keyword == "Sports" | 
               keyword == "Games" | 
               keyword == "Communication" | 
               keyword == "Male" | 
               keyword == "Athletes" | 
               keyword == "Exercise" | 
               keyword == "Social Networks"|
               keyword == "Tournaments & championships" |
               keyword == "Female" |
               keyword == "Cognitive ability" |
               keyword == "Internet") |>
  group_by(year) |> 
  mutate(percent = count/sum(count))

write.csv(field, "~/esports-lit-review/data/field_frequency.csv")
write.csv(fieldstrend, "~/esports-lit-review/data/field_frequency_yearly.csv")
write.csv(topicstrend, "~/esports-lit-review/data/topics_frequency_yearly.csv")

# to do:
## cleaning out the non-english papers (they still exist)
### filter(journalappear, journal != c("Apunts Educació Física i Esports", "Ciencia y deporte (Camagüey, Cuba)", "Revista de Educação Física (Rio de Janeiro. 1932)", "Apunts : educación física y deportes", "Apunts. educació física i esports", "E-motion (Huelva, Spain)", "E-balonmano.com", "Revista da educação física", "Lúdica pedagógica : medio de comunicación de la Facultad de Educación Física de la U.P.N", "Revista Intercontinental de Gestão Desportiva", "Revista de investigación en actividades acuáticas", "Materiales para la historia del deporte", "Educación física y deporte", "Conexões (Universidade Estadual de Campinas. Faculdade de Educação Física)", "Actividad física y deporte", "Journal of Korea Game Society", "Revista internacional de ciencias del deporte", "Sport TK (Internet)", "SosQuua : revista especializada en gastronomía", "Sportis (A Coruña)", "Revista de Psicología Aplicada al Deporte y al Ejercicio Físico (Online)", "Motricidade", "Teorìâ ta metodika fìzičnogo vihovannâ", "JOURNAL OF THE KOREA CONTENTS ASSOCIATION", "Movimento (Porto Alegre, Brazil)", "Procedia computer science", "Revista Tecnologia e Sociedade", "Sloboz͡h︡ansʹkyĭ naukovo-sportyvnyĭ visnyk", "Физическая культура. Спорт. Туризм. Двигательная рекреация", "Acta Universitatis Lodziensis. Folia sociologica"))