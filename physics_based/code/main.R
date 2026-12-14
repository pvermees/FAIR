# run main.jl first
graphics.off()
library(IsoplotR)
script_dir <- dirname(normalizePath(sys.frame(1)$ofile))
fname <- file.path(script_dir, "/../data/LuHf.csv")
dat <- read.csv(file=fname, header=TRUE, sep=",", check.names=FALSE)

include_standard <- FALSE

GWA2 <- read.data(x=dat[grepl("^GWA_2", dat$name),-1],method="Lu-Hf",format=2)
# Hogsbo <- read.data(x=dat[grepl("^Hogsbo_P", dat$name),-1],method="Lu-Hf",format=2)
GWA1 <- read.data(x=dat[grepl("^GWA_1", dat$name),-1],method="Lu-Hf",format=2)
BP <- read.data(x=dat[grepl("^BP", dat$name),-1],method="Lu-Hf",format=2)
Pilbara <- read.data(x=dat[grepl("^Pilbara", dat$name),-1],method="Lu-Hf",format=2)
Heftjetjern <- read.data(x=dat[grepl("^Heftjetjern", dat$name),-1],method="Lu-Hf",format=2)

GWA2_isochron <- isochron(GWA2,inverse=TRUE,plot=FALSE)
# Hogsbo_isochron <- isochron(Hogsbo,inverse=TRUE,plot=FALSE,anchor=1)
GWA1_isochron <- isochron(GWA1,inverse=TRUE,plot=FALSE)
BP_isochron <- isochron(BP,inverse=TRUE,plot=FALSE,omit=29)
Pilbara_isochron <- isochron(Pilbara,inverse=TRUE,plot=FALSE)
Heftjetjern_isochron <- isochron(Heftjetjern,inverse=TRUE,plot=FALSE,omit=3)

pdf(file=file.path(script_dir, "/../figures/LuHf.pdf"),width=6,height=5)

op <- par(mar=c(4,4,1,1),mgp=c(2,1,0))

pooled <- rbind(BP$x,GWA1$x,GWA2$x,Pilbara$x,Heftjetjern$x)#,Hogsbo$x)
plot(x=c(0,1.1*max(pooled[,"Lu176Hf176"])),
     y=c(0,1.1*max(pooled[,"Hf177Hf176"])),
     type="n",bty="n",
     xlab=expression(""^176*"Lu/"^176*"Hf"),
     ylab=expression(""^177*"Hf/"^176*"Hf"))

scatterplot(GWA2$x,fit = GWA2_isochron,add=TRUE,show.ellipses=-1,box=FALSE)
scatterplot(GWA1$x,fit = GWA1_isochron,add=TRUE,show.ellipses=-1,box=FALSE)
# scatterplot(Hogsbo$x,fit = Hogsbo_isochron,add=TRUE,show.ellipses=-1,box=FALSE)
scatterplot(BP$x,fit = BP_isochron,add=TRUE,show.ellipses=-1,box=FALSE)
scatterplot(Pilbara$x,fit = Pilbara_isochron,add=TRUE,show.ellipses=-1,box=FALSE)
scatterplot(Heftjetjern$x,fit = Heftjetjern_isochron,add=TRUE,show.ellipses=-1,box=FALSE)

colours <- c("#E69F0080","#56B4E980","#009E7380","#D55E0080","#0072B280")#,"#FFFF0080")

scatterplot(GWA2$x,add=TRUE,ellipse.fill=colours[1],box=FALSE)
# scatterplot(Hogsbo$x,add=TRUE,ellipse.fill=colours[2],box=FALSE)
scatterplot(GWA1$x,add=TRUE,ellipse.fill=colours[3],box=FALSE)
scatterplot(BP$x,add=TRUE,ellipse.fill=colours[4],box=FALSE,omit=29)
scatterplot(Pilbara$x,add=TRUE,ellipse.fill=colours[5],box=FALSE)
scatterplot(Heftjetjern$x,add=TRUE,ellipse.fill=colours[2],box=FALSE,omit=3)

GWA2_ci <- IsoplotR::ci(x=GWA2_isochron$age[1],sx= GWA2_isochron$age[2])
# Hogsbo_ci <- IsoplotR::ci(x=Hogsbo_isochron$age[1],sx= Hogsbo_isochron$age[2])
GWA1_ci <- IsoplotR::ci(x=GWA1_isochron$age[1],sx= GWA1_isochron$age[2])
BP_ci <- IsoplotR::ci(x=BP_isochron$age[1],sx= BP_isochron$age[2])
Pilbara_ci <- IsoplotR::ci(x=Pilbara_isochron$age[1],sx= Pilbara_isochron$age[2])
Heftjetjern_ci <- IsoplotR::ci(x=Heftjetjern_isochron$age[1],sx= Heftjetjern_isochron$age[2])
results <- c(bquote("GWA 2: " * 
                    .(round(GWA2_isochron$age[1],0)) %+-%
                    .(round(GWA2_ci,0)) * " Ma" *
                    " (MSWD = " * .(round(GWA2_isochron$mswd,2)) * ")"),
#             bquote("Hogsbo: " * 
#                    .(round(Hogsbo_isochron$age[1],0)) %+-% 
#                    .(round(Hogsbo_ci,1)) * " Ma" *
#                    " (MSWD = " * .(round(Hogsbo_isochron$mswd,2)) * ")"),
             bquote("GWA 1: " * 
                    .(round(GWA1_isochron$age[1],0)) %+-% 
                    .(round(GWA1_ci,0)) * " Ma" *
                    " (MSWD = " * .(round(GWA1_isochron$mswd,2)) * ")"),
             bquote("BP: " * 
                    .(round(BP_isochron$age[1],0)) %+-%
                    .(round(BP_ci,1)) * " Ma" *
                    " (MSWD = " * .(round(BP_isochron$mswd,2)) * ")"),
             bquote("Pilbara: " * 
                    .(round(Pilbara_isochron$age[1],0)) %+-%
                    .(round(Pilbara_ci,1)) * " Ma" *
                    " (MSWD = " * .(round(Pilbara_isochron$mswd,2)) * ")"),
             bquote("Heftjetjern: " * 
                    .(round(Heftjetjern_isochron$age[1],0)) %+-%
                    .(round(Heftjetjern_ci,1)) * " Ma" *
                    " (MSWD = " * .(round(Heftjetjern_isochron$mswd,2)) * ")"))

legend("topright",legend=results,col=colours,pch=16,bty="n",xpd=NA,y.intersp=1.5)

par(op)

dev.off()