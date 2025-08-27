#Business Analysis with Unstructured data
#Pre-Class Assignment: R Script for Episode 2.1 Tokenization and frequencies
#Student Name: Abi Joshua George (46656697)

#Step 1: Building a small text object

my_txt <- c("I think data is the new bacon",
            "What is more is that I think that text analytics is the new turkey bacon",
            "Very few people know how good canadian bacon is",
            "Even fewer people know how a beaver tail tastes like",
            "Ricotta cheese is not so good")


#Step 2: Putting the vector in a data frame

install.packages("dplyr")
library(dplyr)
mydf <- data.frame(line = 1:5, text = my_txt)
print(mydf)


#Step 3: Tokenizing the mydf dataframe
install.packages("tidytext")
install.packages("tidyverse")
library(tidytext)
library(tidyverse)
token_list <- mydf %>%
             unnest_tokens(word, text)
print(token_list)


#Step 4: Token Frequencies
frequencies_token <- mydf %>%
                     unnest_tokens(word, text) %>%
                     count(word, sort = TRUE)
print(frequencies_token)


#Step 5: Stop Words
install.packages("stringr")
library(stringr)

data(stop_words)
frequencies_tokens_nostop <- mydf %>%
                             unnest_tokens(word, text) %>%
                             anti_join(stop_words) %>%
                             count(word, sort = TRUE)
print(frequencies_tokens_nostop)


#Step 6: Token Frequency Histograms
library(ggplot2)
freq_hist <- mydf %>%
             unnest_tokens(word, text) %>%
             anti_join(stop_words) %>%
             count(word, sort = TRUE) %>%
             mutate(word = reorder(word, n)) %>%
             ggplot(aes(word, n)) +
             geom_col() +
             xlab(NULL) +
             coord_flip()
print(freq_hist)
