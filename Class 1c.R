cholesterol_level <- 220
if (cholesterol_level > 230){print("high cholesterol")}
systolic_bp <- 130
if (systolic_bp < 120) {print("Bp is normal")
} else {print("Bp is high")
    }
raw_data <- read.csv(file.choose())
raw_data
clean_data <- raw_data
str(clean_data)
factor_cols <- c("gender", "smoker", "diagnosis")
print(factor_cols)
for (col in factor_cols) {
    clean_data[[col]] <- as.factor(clean_data[[col]])
}
str(clean_data)
str(raw_data)
binary_cols <- c("smoker")
str(binary_cols)
print("smoker")
for (col in binary_cols) {
  clean_data[[col]] <- ifelse(clean_data$smoker == "Yes", 1, 0 )
}
  str(clean_data)
  str(raw_data)
save.image(file = "full_workspace.RData")

