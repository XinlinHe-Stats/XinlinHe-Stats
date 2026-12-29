# Synthetic experiment: repeated indicators of household financial strain.
# Base R only. All indicators use the same scale and loading.
set.seed(20261229)
B <- 1000L
n <- 500L
beta <- 0.6
grid <- expand.grid(k=c(1,3,6,12),rho=c(0,.5))
run <- function(k,rho){
 sims <- replicate(B,{
   strain <- rnorm(n)
   burden <- beta*strain+rnorm(n)
   common <- rnorm(n)
   errors <- matrix(rnorm(n*k),n,k)
   score <- strain+sqrt(rho)*common+sqrt(1-rho)*rowMeans(errors)
   b <- cov(score,burden)/var(score)
   se <- sqrt(sum(((burden-mean(burden))-b*(score-mean(score)))^2)/
              ((n-2)*sum((score-mean(score))^2)))
   c(b,abs(b-beta)<=qt(.975,n-2)*se)
 })
 target <- beta/(1+rho+(1-rho)/k)
 data.frame(k,rho,expected=target,estimate=mean(sims[1,]),mcse=sd(sims[1,])/sqrt(B),
            bias=mean(sims[1,])-beta,coverage=mean(sims[2,]))
}
out <- do.call(rbind,Map(run,grid$k,grid$rho))
stopifnot(all(abs(out$estimate-out$expected)<5*out$mcse),nrow(out)==8)
write.csv(out,"results.csv",row.names=FALSE)
print(out,digits=3)
