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

# fields frequency bar chart
ggplot(field, aes(keyword)) +
  geom_bar() +
  theme_classic()

# annual publications (remove NA)
ggplot(subset(timeline, year != c("NA")), aes(year)) + 
  geom_bar() +
  theme_classic() +
  xlab("Year") +
  ylab("Publications") +
  ylim(c(0,400)) +
  xlim(c(2008, 2027))
  

#topic via keyword freq over year (with colouring)
ggplot(subset(fieldstrend, year != "2027"), aes(x=year, y=percent)) + 
  geom_line(aes(group = topic, color = topic))

ggplot(subset(fieldstrend, year != "2027"), aes(x = year, y = count, fill = topic)) + 
  geom_col()