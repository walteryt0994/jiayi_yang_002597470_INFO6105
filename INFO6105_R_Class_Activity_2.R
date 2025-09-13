# INFO6105 R Class Activity 2: Categorical Variables: Summary and Plot

# We will use the package mosaic, tidyverse, and janitor for our functions and dataset. 
# If you haven’t installed mosaic in a previous lecture: 
#       click on the “Packages” tab in the bottom-right panel of RStudio, 
#       click on “Install”, type mosaic into the window, and click “Install”.
# You only ever need to install the package once, but you will need to load it 
#       each time you want to use it. 
# You can do this by running the following code: 

library(mosaic)   
library(tidyverse)

####  Summarizing Categorical Variables
#  When working with categorical variables, we want to look at frequencies. 
#  We can do that using the tally function.

##  Create a frequency table for the race in the Marriage dataset.

tally(~race, data=Marriage)

#  Answer: 
#    race
#  American Indian           Black        Hispanic           White 
#  1                              22               1              74 


##  Create a relative frequency table for the races.

tally(~race, data= Marriage ,format= "percent")

#  Answer:	race
#  American Indian           Black        Hispanic           White 
#  1.020408       22.448980        1.020408       75.510204 

## Now, let's explore the Marriage dataset a little bit:

View(Marriage)
str(Marriage)

# Answer: 
#   'data.frame':	98 obs. of  15 variables:
#       $ bookpageID   : Factor w/ 49 levels "B230p1209","B230p1354",..: 5 6 7 8 9 1 2 3 4 16 ...
#   $ appdate      : Date, format: "1996-10-29" "1996-11-12" "1996-11-19" "1996-12-02" ...
#   $ ceremonydate : Date, format: "1996-11-09" "1996-11-12" "1996-11-27" "1996-12-07" ...
#   $ delay        : int  11 0 8 5 5 0 16 0 28 10 ...
#   $ officialTitle: Factor w/ 9 levels "BISHOP","CATHOLIC PRIEST",..: 4 6 6 7 7 6 6 6 6 7 ...
#   $ person       : Factor w/ 2 levels "Bride","Groom": 2 2 2 2 2 2 2 2 2 2 ...
#   $ dob          : Date, format: "1964-04-11" "1964-08-06" "1962-02-20" "1956-05-20" ...
#   $ age          : num  32.6 32.3 34.8 40.6 30 ...
#   $ race         : Factor w/ 4 levels "American Indian",..: 4 4 3 2 4 4 4 4 2 4 ...
#   $ prevcount    : int  0 1 1 1 0 1 1 1 0 3 ...
#   $ prevconc     : Factor w/ 2 levels "Death","Divorce": NA 2 2 2 NA NA 2 2 NA 2 ...
#   $ hs           : int  12 12 12 12 12 12 12 12 12 12 ...
#   $ college      : int  7 0 3 4 0 0 0 0 0 6 ...
#   $ dayOfBirth   : num  102 219 51 141 348 52 284 31 338 183 ...
#   $ sign         : Factor w/ 12 levels "Aquarius","Aries",..: 2 6 8 5 9 8 7 1 9 3 ...

tally(~sign, data=Marriage)

# Answer:
#   sign
#   Aquarius       Aries      Cancer   Capricorn      Gemini         Leo       Libra      Pisces Saggitarius     Scorpio      Taurus       Virgo 
#   7          10           8           2           9           7           7          16           9           7           6          10 

# Let's make a barchart of race variable 

barplot(table(Marriage$race))

# Let's make a barchart of sign variable

barplot(table(Marriage$sign))

# Let's make our plots looking more polish and professional

barplot(table(Marriage$race), 
        main = "Bar Chart of race in Marriage dataset",
        xlab = "Categories",
        ylab = "Frequency",
        col = "darkolivegreen1")

barplot(table(Marriage$sign), 
        main = "Bar Chart of sign in Marriage dataset",
        xlab = "Categories",
        ylab = "Frequency",
        col = "skyblue")

pie(table(Marriage$race), 
        main = "Pie Chart of race in Marriage dataset",
        col = hcl.colors(length(table(Marriage$race)), "BluYl"))

pie(table(Marriage$sign), 
    main = "Pie Chart of sign in Marriage dataset",
    col = hcl.colors(length(table(Marriage$sign)), "viridis"))

# Stacked (Segmented) Bar Chart

race_sign <- table(Marriage$race,Marriage$sign)
print(race_sign)

# Create the stacked/Segmented bar plot
barplot(race_sign,
        main = "Race Distribution by Sign",    # Title of the plot
        xlab = "Sign",                       # X-axis label
        ylab = "Race",                        # Y-axis label
        col = hcl.colors(length(table(Marriage$race)), "BluYl"),     # Assign colors to each race
        legend.text = rownames(race_sign),   # Add a legend for races
        args.legend = list(x = "topleft", bty = "n")
        )


#### ISe5
## Chapter 3: Relationships Between Categorical Variables--Contingency Tables

### Section 3.1: Contingency Tables

#### Example 3.1: Exploring Marginal Distributions

# We begin by reading and tallying the data.


library(janitor)
OKCupid <-
    read.csv(
        "http://nhorton.people.amherst.edu/is5/data/OKCupid_CatsDogs.csv", 
        skip = 1
    ) |>
    janitor::clean_names()


names(OKCupid)


View(OKCupid)


# Table 3.1, Contigency Table (Count/Frequency)
tally(~ cats_dogs_both + gender, margin = TRUE, useNA = "no", data = OKCupid)

# Table 3.2, Contingency Table (Relative Count/Relative Frequency)
tally(~ cats_dogs_both + gender,
      format = "percent", margin = TRUE, useNA = "no",
      data = OKCupid
)

### Section 3.2: Conditional Distributions (Given Gender)
tally(cats_dogs_both ~ gender,
      format = "percent", margin = TRUE, useNA = "no",
      data = OKCupid
)

# Table 3.3, Conditional Distributions (Given None,Both,Cat,Dog)
tally(gender ~ cats_dogs_both, format = "percent", margin = TRUE, data = OKCupid)



# We do the same for the Titanic data.


Titanic <- read.csv("http://nhorton.people.amherst.edu/is5/data/Titanic.csv")
tally(~ Class + Survived, format = "percent", margin = TRUE, data = Titanic)
tally(Class ~ Survived, format = "percent", margin = TRUE, data = Titanic)
tally(Survived ~ Class, format = "percent", margin = TRUE, data = Titanic)

par(mfrow = c(1, 2))

aa <- tally(Class ~ Survived, format = "percent", margin = FALSE, data = Titanic)

barplot(aa,
        main = "Class Distribution by Survived",    # Title of the plot
        xlab = "Survived",                       # X-axis label
        ylab = "Class",                        # Y-axis label
        col = hcl.colors(4, "BluYl"),     # Assign colors to each Class
        legend.text = rownames(aa),   # Add a legend for Classes
        args.legend = list(x = "topright", bty = "n")
)

bb <- tally(Survived ~ Class, format = "percent", margin = FALSE, data = Titanic)

barplot(bb,
        main = "Survived Distribution by Class",    # Title of the plot
        xlab = "Class",                       # X-axis label
        ylab = "Survived",                        # Y-axis label
        col = hcl.colors(2, "viridis"),     # Assign colors to each Survived status
        legend.text = rownames(bb),   # Add a legend for Survived status
        args.legend = list(x = "topright", bty = "n")
)

par(mfrow = c(1, 1))

cc <- tally(~ Class + Survived, format = "percent", margin = FALSE, data = Titanic)


mosaicplot(cc,
           main = "Survived Distribution by Class",    # Title of the plot
           col = hcl.colors(2, "viridis"))     # Assign colors to each race


#### --- End of Categorical Variables for Week 2 ---