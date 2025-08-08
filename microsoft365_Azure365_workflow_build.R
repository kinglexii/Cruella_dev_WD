h## ---------------------------
## Script name: Microsoft365r/AzureR EDA and Workflow Build
## Purpose of script:
## Author: Alexandra Akaakar
## Date Created: 2024-10-07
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
# source("functions/packages.R")       # loads up all the packages we need

## ---------------------------

## load up our functions into memory

# source("//office/dfs/Philanthropy-Private/AKAAKARA/MyData/My Documents/aRsenal/functions_R.R", echo=TRUE) 
# source("//office.ads.gvsu.edu/dfs/Philanthropy-Data/PROJECTS/Active/DATA QUALITY AA/3. Working Files/dataqualitycheck/phase 1/data_quality_functions.R")
## ---------------------------'
library(Microsoft365R)


#
outl <- get_personal_outlook()
outlb <- get_business_outlook()


# list the most recent emails in your Inbox
outl$list_emails()

# create and send a new email
outl$create_email("Hello from R", subject="Hello", to="bob@example.com")$send()

# list your mail folders
outl$list_folders()

# get some common folders
inbox <- outl$get_inbox()
drafts <- outl$get_drafts()
sent <- outl$get_sent_items()
deleted <- outl$get_deleted_items()

# get a specific folder by name
folder <- outl$get_folder("myfolder")s



# create a draft email
em <- outl$create_email("Hello from R", subject="Hello",
                        to="bob@example.com", cc="charlie@example.com")

# or: create a blank draft, then add details
em <- outl$create_email()
em$set_body("Hello from R")
em$set_subject("Hello")
em$set_recipients(to="bob@example.com", cc="charlie@example.com")

# alternatively, use method chaining to achieve the same thing
em <- outl$
  create_email()$
  set_body("Hello from R")$
  set_subject("Hello")$
  set_recipients(to="bob@example.com", cc="charlie@example.com")


#To create an email in HTML format, set the content_type argument to “html”.

em <- outl$create_email("<h2>Hello world!</h2>", content_type="html")



