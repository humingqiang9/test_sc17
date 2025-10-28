# R script to create a scatter plot and save it with a random filename

# Generate some sample data
set.seed(42)  # For reproducible results
x <- rnorm(100, mean = 5, sd = 2)
y <- 2 * x + rnorm(100, mean = 0, sd = 1)

# Create a random filename
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
png(plot_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values", 
     pch = 19, 
     col = "blue",
     cex = 0.8)
abline(lm(y ~ x), col = "red", lwd = 2)  # Add regression line
dev.off()

cat("Scatter plot saved as:", plot_filename, "\n")