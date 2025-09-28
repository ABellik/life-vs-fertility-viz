if(!requireNamespace("animint2")){
  if(!requireNamespace("remotes"))install.packages("remotes")
  remotes::install_github("tdhock/animint2")
}

library(animint2)

data(WorldBank, package="animint2")

WorldBank$Region <- sub(" (all income levels)", "", WorldBank$region, fixed=TRUE)

WorldBank1975 <- subset(WorldBank, year==1975)

scatter <- ggplot()+
  geom_point(
    mapping=aes(x=life.expectancy, y=fertility.rate, color=Region),
    data=WorldBank1975)
scatter

animint(scatter)