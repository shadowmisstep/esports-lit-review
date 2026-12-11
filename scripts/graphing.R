library(tidyverse)

journalappear <- read_csv("~/esports-lit-review/data/journal_frequency.csv")
topics <- read_csv("~/esports-lit-review/data/topic_frequency.csv")
field <- read_csv("~/esports-lit-review/data/field_frequency.csv")
timeline <- read_csv("~/esports-lit-review/data/timeline.csv")
fieldstrend <- read_csv("~/esports-lit-review/data/field_frequency_yearly.csv")

# journal bar chart
ggplot(subset(journalappear, count >= 10), aes(x=journal, y=count, fill = journal)) + 
  geom_col() + 
  coord_flip() +
  theme_classic() +
  xlab("Journal") +
  ylab ("Papers Published") +
  scale_y_continuous(breaks = seq(0, 80, by = 10)) +
  paletteer::scale_fill_paletteer_d("Polychrome::palette36") +
  theme(legend.position = "none", axis.text.y = element_text(size = 6))
  

# keyword frequency bar chart - top 25 keywords
ggplot(subset(topics, count >= 75), aes(x = keyword, y = count)) +
  geom_col() +
  theme_classic() +
  theme(axis.text.x = element_text(size = 6, angle = 90, hjust=1, vjust = 0.4)) +
  xlab("Keyword") +
  ylab("Articles")

ggplot(subset(topicstrend), aes(x=year, y=count)) + 
  geom_line(aes(group = keyword, color = keyword)) +
  theme_classic() +
  theme(axis.text.x = element_text(size = 7),
        legend.title = element_blank(),
        legend.position = c(0.25, 0.6),
        legend.background = element_rect(fill = "white")) +
  paletteer::scale_fill_paletteer_d("Polychrome::palette36") +
  xlab("Year") +
  ylab("% of Total Articles / Year") +
  ylim(c(0,100)) +
  xlim(c("2009", "2010", "2011", "2012", "2013", "2014", "2015", "2016", "2017", "2018", "2019", "2020", "2021", "2022", "2023", "2024", "2025", "2026"))

# fields frequency bar chart
ggplot(field, aes(keyword)) +
  geom_bar() +
  theme_classic() +
  theme(axis.text.x = element_text(size = 6, angle = 90, hjust=1, vjust = 0.4)) +
  xlab("Field of Study") +
  ylab("Articles")

# annual publications (remove NA)
ggplot(subset(timeline, year != c("NA")), aes(year)) + 
  geom_bar() +
  theme_classic() +
  xlab("Year") +
  ylab("Publications") +
  ylim(c(0,400)) +
  xlim(c(2008, 2027))
  

#topic via field freq over year (with colouring)
ggplot(subset(fieldstrend), aes(x=year, y=percent)) + 
  geom_line(aes(group = topic, color = topic)) +
  theme_classic() +
  theme(legend.title = element_blank()) +
  ylim(c(0,1)) +
  xlim(c(2009, 2026))


ggplot(subset(fieldstrend, year != "2027"), aes(x = year, y = count, fill = topic)) + 
  geom_col()



