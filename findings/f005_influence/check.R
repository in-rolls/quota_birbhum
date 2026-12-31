source("reproduction/models.R")
out <- "findings/f005_influence/results"
dir.create(out,recursive=TRUE,showWarnings=FALSE)
audit <- function(x,y,name) {
  z <- aggregate(as.numeric(y),list(gp=x$gpnum,r=x$r),mean)
  a <- sort(z$x[z$r==1])
  b <- sort(z$x[z$r==0])
  gap <- mean(a)-mean(b)
  if(name %in% results$outcome) stopifnot(abs(gap-results$estimate[match(name,results$outcome)])<1e-8)
  drop <- vapply(seq_len(nrow(z)),function(i) diff(tapply(z$x[-i],z$r[-i],mean)),numeric(1))
  # Each exchange subtracts a treated outcome and adds a control outcome
  # to one total, with the reverse change to the other total.
  stopifnot(length(a)==54,length(b)==107)
  bind_rows(lapply(c(1,2,4,8),function(k) {
    lo <- mean(c(head(a,-k),head(b,k)))-mean(c(tail(b,-k),tail(a,k)))
    hi <- mean(c(tail(a,-k),tail(b,k)))-mean(c(head(b,-k),head(a,k)))
    stopifnot(lo<=gap+1e-10,hi>=gap-1e-10)
    data.frame(name,gap,drop_min=min(drop),drop_max=max(drop),pairs=k,lo,hi,
               top_two=sum(tail(sort(z$x),2))/sum(z$x))
  }))
}
save_table(bind_rows(
  audit(v,private,"Private"),audit(v,public,"Public"),
  audit(v,v$water,"Wells and hand pumps"),audit(v,v$irrigation,"Irrigation"),
  audit(d,d$vroad==1,"Road good"),audit(b,b$gtubb==1,"GP new tube well"),
  audit(b,b$gmetb==1 | b$gmetr==1,"GP metal road"),audit(b,b$gssk==1,"GP education center")
),"influence")
