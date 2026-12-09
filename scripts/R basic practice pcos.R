expression <- c(4.5,7.2,5.8)
mean(expression)
max(expression)
min(expression)
length(expression)
expression[expression>5]
sum(expression>5)
which(expression>5)
expression <- c(2.1, 8.4, 3.5, 9.2, 4.6)
expression[expression>5]
high_expression <- expression[expression>8]
length(high_expression)
sample <- data.frame(
  Sample = c("S1","S2","S3","S4"),
  Expression = c(2.1,8.4,3.5,9.2),
  Group = c("Control","PCOS","Control","PCOS")
)
sample
sample$Expression
sample$Group == "PCOS"
sample$Expression[sample$Group == "PCOS"]
mean(sample$Expression[sample$Group == "PCOS"])
mean(sample$Expression[sample$Group == "Control"])
barplot(
  c(2.8,8.8),
  names.arg = c("Control","PCOS"),
  main = "Average Gene Expression",
  ylab = "Expression"
)
barplot(
  c(2.8,8.8),
  names.arg = c("Control","PCOS"),
  main = "PCOS vs Control",
  ylab = "Expression"
)
boxplot(
  Expression ~ Group,
  data = sample,
  main = "PCOS vs Control",
  ylab = "Gene Expression"
)
stripchart(
  Expression ~ Group,
  data = sample,
  vertical = TRUE,
  method = "jitter",
  add = TRUE,
  pch = 16
)
aggregate(
  Expression ~ Group,
  data = sample,
  FUN = mean
)
write.csv(sample,"pcos_sample.csv",row.names= FALSE)
pcos_data <- read.csv("pcos_sample.csv")
pcos_data
dim(pcos_data)
head(pcos_data)
tail(pcos_data)
is.na(pcos_data)
sum(is.na(pcos_data))
install.packages("ggplot2")
library(ggplot2)
pcos_data[1:2,]
pcos_data[,"Expression"]
gwtwd()