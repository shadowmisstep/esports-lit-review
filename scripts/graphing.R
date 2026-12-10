
# journal bar chart
ggplot(subset(journalappear, Freq >= 10), aes(x=Var1, y=Freq)) + 
  geom_col() + 
  coord_flip()

# keyword frequency bar chart - top 25 keywords
ggplot(subset(topics, count >= 75), aes(x = keyword, y = count)) +
  geom_col()

# fields frequency bar chart
ggplot(field, aes(keyword)) +
  geom_bar()

# annual publications (remove NA)
ggplot(subset(timeline, year != c("NA")), aes(year)) + 
  geom_bar()

#topic via keyword freq over year (with colouring)
ggplot(subset(fieldstrend, year != "2027"), aes(x=year, y=percent)) + 
  geom_line(aes(group = topic, color = topic))

ggplot(subset(fieldstrend, year != "2027"), aes(x = year, y = count, fill = topic)) + 
  geom_col()