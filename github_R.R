## ---------------------------
## Script name: github r
## Purpose of script: The GitHub.com API provides a service for interacting with the social coding platform GitHub
## Author: Alexandra Akaakar
## Date Created: 2024-07-19
##
## Copyright (c) Optimus_prime, 2024
## Email: akaakara@gvsu.edu
##
## ---------------------------
##
## Notes:
##   
##
## ---------------------------

## check top level directory
here::here()
## ---------------------------
## ---------------------------
## load up the packages we will need:  (uncomment as required)

require(tidyverse)
require(data.table)
library(pacman)
p_load('jsonlite', 'httr')
# source("functions/packages.R")       # loads up all the packages we need

## ---------------------------

## load up our functions into memory

# source("//office/dfs/Philanthropy-Private/AKAAKARA/MyData/My Documents/aRsenal/functions_R.R", echo=TRUE) 
# source("//office.ads.gvsu.edu/dfs/Philanthropy-Data/PROJECTS/Active/DATA QUALITY AA/3. Working Files/dataqualitycheck/phase 1/data_quality_functions.R")
## ---------------------------

"This script demonstrates API access in R, working with lists and nested lists"


"the github api can be used for free but for serious data collection it is recommended to signup and generate a personal access token"

"github provides two API's, a rest api and a graphql api. we will be querying the REST API because the GraphQL API is quite complex"




"with the github api we can search for users, repositories, discussions and more by constructing a search query."
#to learn more go here: https://docs.github.com/en/rest/search/search?apiVersion=2022-11-28#constructing-a-search-query


#API call to retrieve public profile data
profile_data <- fromJSON('https://api.github.com/users/briancherron')

#retrieve profile repos. when json result is all arrays, instead of a list it returns a dataframe
profile_repos <- fromJSON('https://api.github.com/users/briancherron/repos')



#retrieve data about a project repository. returns a list. it cannot just be piped into a dataframe
project_repo <- fromJSON('https://api.github.com/repos/tidyverse/dplyr') 

#retrieve data about a project issue
project_issue <- fromJSON('https://api.github.com/repos/tidyverse/dplyr/issues/5958')


#Accounts that use r and report nigeria as their location. the profile data for each search result is in items
search_results <- fromJSON('https://api.github.com/search/users?q=language:r+location:nigeria')
head(search_results$items[,1:3])

#get the profile detail of each user 
r_users_nigeria <- search_results$items$login


#build an API query to fetch profile information for each user
users_query <- paste0('https://api.github.com/users/', r_users_nigeria)

#fromjson can only accept a single string as query, we use lapply to pass each query and store the result as a list of lists. 
users_details <- lapply(users_query, fromJSON)

#nested lists are hard to work with, convert to dataframe. function below is demo function. slide real function to continue workflow

users_rows <- lapply(users_details, function(d) {#TBD
  # select information that we need and generate a dataframe with a single row
  data.frame(login = d$login,
             name = d$name,
             loc = d$location,
             repos = d$public_repos,
             followers = d$followers,
             stringsAsFactors = FALSE)
})

# combine all dataframe rows to form the final dataframe
users_df <- do.call(rbind, users_rows)
# gives a dataframe with login, name, location, number of repos, number of followers
users_df

#workign with API results in R requires manual effort. there is no convenience wrapper package for the github API.

#follow documentation to generate PAT. store it as environment variable.

# to use authenticated requetss send HTTP requests directly . one way to do this is with HTTR::GET

library(httr)

PAT <- Sys.getenv("GitHub_token")

response <- GET('https://api.github.com/user', authenticate('<account name>', PAT))
account_details <- fromJSON(httr::content(response, as = 'text'))
account_details




res = GET(“http://api.open-notify.org/iss-pass.json",query = list(lat = 40.7, lon = -74))