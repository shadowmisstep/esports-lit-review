library(jsonlite)

#import bibtex json file
body <- fromJSON("~/esports-lit-review/bibliography.json", flatten = TRUE)

#broad journal freq table
journalappear <- table(body$fields.journal)

#cleaning out keywords and creating corpus for voyant
keywords <- select(body, fields.title, fields.keywords)
write.csv(keywords, "~/esports-lit-review/keywords.csv")

# to do:
## cleaning out the non-english papers (they still exist)
### filter(journalappear, journal != c("Apunts Educació Física i Esports", "Ciencia y deporte (Camagüey, Cuba)", "Revista de Educação Física (Rio de Janeiro. 1932)", "Apunts : educación física y deportes", "Apunts. educació física i esports", "E-motion (Huelva, Spain)", "E-balonmano.com", "Revista da educação física", "Lúdica pedagógica : medio de comunicación de la Facultad de Educación Física de la U.P.N", "Revista Intercontinental de Gestão Desportiva", "Revista de investigación en actividades acuáticas", "Materiales para la historia del deporte", "Educación física y deporte", "Conexões (Universidade Estadual de Campinas. Faculdade de Educação Física)", "Actividad física y deporte", "Journal of Korea Game Society", "Revista internacional de ciencias del deporte", "Sport TK (Internet)", "SosQuua : revista especializada en gastronomía", "Sportis (A Coruña)", "Revista de Psicología Aplicada al Deporte y al Ejercicio Físico (Online)", "Motricidade", "Teorìâ ta metodika fìzičnogo vihovannâ", "JOURNAL OF THE KOREA CONTENTS ASSOCIATION", "Movimento (Porto Alegre, Brazil)", "Procedia computer science", "Revista Tecnologia e Sociedade", "Sloboz͡h︡ansʹkyĭ naukovo-sportyvnyĭ visnyk", "Физическая культура. Спорт. Туризм. Двигательная рекреация", "Acta Universitatis Lodziensis. Folia sociologica"))
## keywords freq tables + collocates
## title freq tables + collocateS?
## mostly just doing this via voyant sorry Rohan