
# journal bar chart
ggplot(bodylang_english, aes(fields.journal)) + geom_bar()

# keyword frequency bar chart
ggplot(keywordmelt, aes(value)) + geom_bar()
## probably best to sort this in a way where it's like, top 20? The jump is kind of unhinged