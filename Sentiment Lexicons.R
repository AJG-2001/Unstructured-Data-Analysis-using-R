#Business Analysis with Unstructured data
#Pre-Class Assignment: R Script for Sentiment Lexicons
#Student Name: Abi Joshua George (46656697)

# Sentiment in tidytext()
install.packages("textdata")
library(textdata)
library(tidytext)
library(dplyr)
afinn <- get_sentiments("afinn")
nrc <- get_sentiments("nrc")
bing <- get_sentiments("bing")

sentiments <- bind_rows(mutate(afinn, lexicon = "afinn"),
                        mutate(nrc, lexicon = "nrc"),
                        mutate(bing, lexicon = "bing")
                        )

sentiments %>%
  filter(lexicon == "afinn")

unique(sentiments$sentiment)
summary(sentiments$value)


# Subset the data to get distinct lexicons
afinn_sentiment <- subset(sentiments, lexicon == "afinn")
 filter(afinn_sentiment, sentiment == "surprise")
 
nrc_sentiment <- subset(sentiments, lexicon == "nrc")
 filter(nrc_sentiment, sentiment == "trust")
 
bing_sentiment <- subset(sentiments, lexicon == "bing")
 filter(bing_sentiment, sentiment == "negative")
 