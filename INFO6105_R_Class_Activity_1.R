# INFO6105 R Class Activity 1: Intro to R & Basic Operations

# Learning Goal: Become familiar with the RStudio interface and perform basic arithmetic operations in R.

# Part 1: Getting Started with RStudio
# This part involves visual identification of RStudio panels (Source Editor, Console, Environment/History, Files/Plots/Packages/Help)
# and learning how to save an R script. No R code is directly executed in this section for output.

# Part 2: Your First Plot

x_values <- c(1, 2, 3, 4, 5)
y_values <- c(2, 4, 6, 8, 10)

plot(x = x_values, y = y_values,
     main = "My First R Plot",
     xlab = "X-axis Label",
     ylab = "Y-axis Label")


# Part 3: Basic Arithmetic Operations in R

# Addition:
5 + 3

# Subtraction:
10 - 2

# Multiplication:
4 * 6

# Division:
20 / 5

# Exponentiation (e.g., 2 to the power of 3):
2 ^ 3

# Square root (using the built-in `sqrt()` function):
sqrt(16)

# --- Your Turn exercises ---

# 1. Compute 567 multiplied by 23.
567 * 23

# 2. Compute 200 divided by 12.
200 / 12

# 3. Compute 2.67 raised to the power of 2.5.
2.67 ^ 2.5

# 4. Compute (10+3) raised to the power of 3.
(10 + 3) ^ 3

# 5. Compute the square root of 121.
sqrt(121)

# --- Additional practice exercises ---

# 6. Compute 467 divided by 21.9.
467 / 21.9

# 7. Compute (0.25) * (0.75) / 205.
(0.25) * (0.75) / 205

# 8. Assign 'x' to be 5, then multiply 'x' by 3 and add 2.
x <- 5 # The 'assign' operator ' appropr ' and '.' as found in R activities.
x * 3 + 2

# 9. Assign 'z' to be 8 and then multiply 'x' and 'z' and add 'y'.
# First, define 'y' for this example. Let's assume 'y' is 10 for demonstration.
y <- 10
z <- 8
x * z + y

# 10. Assign 'x' to be 2.2 and assign 'y' to be 3.3. Compute (y^2 + x^2) / (y^2 - x^2).
x <- 2.2
y <- 3.3
(y^2 + x^2) / (y^2 - x^2)

# 11. Assign 'total' to be 100 and 'points' to be 80. Compute points divided by total.
total <- 100
points <- 80
points / total

# --- End of Basic Operations for Week 1 ---
 
