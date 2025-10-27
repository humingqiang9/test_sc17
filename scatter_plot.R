# R script to create a scatter plot and save it with a random filename

# Generate random data
set.seed(Sys.time())
x <- runif(100, min=0, max=100)
y <- runif(100, min=0, max=100)

# Generate random filename
random_number <- sample(1000:9999, 1)
filename <- paste0("scatter_plot_", random_number, ".png")

# Create scatter plot
plot(x, y, 
     main="Scatter Plot", 
     xlab="X Values", 
     ylab="Y Values", 
     pch=19, 
     col="blue")

# Save the plot to a file with random name
png(filename, width=800, height=600)
plot(x, y, 
     main="Scatter Plot", 
     xlab="X Values", 
     ylab="Y Values", 
     pch=19, 
     col="blue")
dev.off()

cat("Scatter plot saved to:", filename, "\n")