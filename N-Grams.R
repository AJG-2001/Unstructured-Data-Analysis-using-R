#Business Analysis with Unstructured data
#Pre-Class Assignment: R Script for N-Grams
#Student Name: Abi Joshua George (46656697)


install.packages("janeaustenr")
install.packages("tidyr")
install.packages("igraph")
install.packages("ggraph")
library(dplyr)
library(tidyr)
library(janeaustenr)
library(igraph)
library(ggraph)
library(tidytext)

# Bigram
austen_bigrams <- austen_books() %>%
                  unnest_tokens(bigram, text, token = "ngrams", n = 2 )

austen_bigrams

austen_bigrams %>%
  count(bigram, sort = TRUE)

# To remove stop words from the bigram data
bigrams_separated <- austen_bigrams %>%
                     separate(bigram, c("word1", "word2"), sep = " ")

bigrams_filtered <- bigrams_separated %>%
  filter(!word1 %in% stop_words$word) %>%
  filter(!word2 %in% stop_words$word)


# Creating the new bigram: "no-stop-words"
bigram_counts <- bigrams_filtered %>%
                 count(word1, word2, sort = TRUE)
bigram_counts
  

# Quadrograms
quadrogram <- austen_books() %>%
 unnest_tokens(quadrogram, text, token = "ngrams", n = 4) %>%
 separate(quadrogram, c("word1", "word2", "word3", "word4"), sep = " ") %>%
 filter(!word1 %in% stop_words$word) %>%
 filter(!word2 %in% stop_words$word) %>%
 filter(!word3 %in% stop_words$word) %>%
 filter(!word4 %in% stop_words$word)
  
quadrogram


# Visualizing a Network
bigram_graph <- bigram_counts %>%
                filter(n > 20) %>%
                graph_from_data_frame()
bigram_graph


# Plotting the graph
ggraph(bigram_graph, layout = "fr") +
  geom_edge_link() +
  geom_node_point() +
  geom_node_text(aes(label = name), vjust = 1, hjust = 1)

