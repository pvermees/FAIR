path = joinpath("..", "data", "LuHf")
myrun = load(path;format="Agilent")
method = Gmethod(name="Lu-Hf",
                groups=Dict("Hogsbo" => "Hogsbo", "NIST610_P" => "NIST610"),
                P=Pairing(ion="Lu176",proxy="Lu175",channel="Lu175 -> 175"),
                D=Pairing(ion="Hf176",proxy="Hf176",channel="Hf176 -> 258"),
                d=Pairing(ion="Hf177",proxy="Hf178",channel="Hf178 -> 260"),
                standards=Set(["Hogsbo"]),
                PAcutoff=4.5e6)
Calibration!(method;standards=Set(["NIST610_P"]),mass_shift=82)
method.D.interferences["Lu176"] = Interference(proxy="Lu175",channel="Lu175 -> 257")
fit = KJ.process!(myrun,method)
internofit = KJ.internochron(myrun,method,fit,"GWA_1";y0=3.55,sy0=0.05)
p1 = KJ.internoplot(myrun,method,fit,"GWA_1";ms=3,y0prior=3.55,sy0prior=0.05)
samp = myrun[50]
# highlight the points of samp in the pooled isochron
a = KJ.ACruncher(samp,method,fit)
Plots.scatter!(p1,a.Phat./a.Dhat,a.dhat./a.Dhat;
               ms=3,ma=1.0,markercolor=:yellow,label=samp.sname)
# hide the lines, ribbon and pooled data points of internoplot from the legend
for s in p1.series_list[1:end-1]
    s[:label] = ""
end
# legend entry for the pooled data points, listed after samp: an empty
# series with the same markers as the pooled scatter
pooled = only(filter(s -> s[:seriestype] == :scatter, p1.series_list[1:end-1]))
Plots.scatter!(p1,[NaN],[NaN];label="other spots",
               ms=pooled[:markersize],ma=pooled[:markeralpha],
               markercolor=pooled[:markercolor],
               markerstrokecolor=pooled[:markerstrokecolor],
               markerstrokealpha=pooled[:markerstrokealpha])
Plots.plot!(p1; legend=(0.78,0.75))
p2, offset = KJ.plot_averat_residuals(samp,method,fit;
                                      ms=4,ma=0.8,return_offset=true,
                                      cpalette=:cool,legend=(0.78,0.65))
# add the internochron fit of internoplot_residuals (lines only, no points)
x0, _, y0, _, _ = KJ.internochron(samp,method,fit;y0=internofit.y0[1],sy0=0)
Pi = KJ.getP(x0,y0;a...)
di = KJ.getd(x0,y0;a...)
Di = @. Pi/x0 + di/y0
ions = [method.P.ion,method.D.ion,method.d.ion]
yi = KJ.transformeer(KJ.DataFrame([Pi Di di],ions),"";offset=offset)
t = KJ.swinData(samp)[:,1]
for yicol in eachcol(yi)
    Plots.plot!(p2,t,yicol;linecolor=:red,linestyle=:solid,linewidth=2.0,label="")
end
# legend entries for the two fits
Plots.plot!(p2,[NaN],[NaN];linecolor=:black,linestyle=:solid,label="average ratio")
Plots.plot!(p2,[NaN],[NaN];linecolor=:red,linestyle=:solid,linewidth=2.0,label="internochron")
# panel labels above the top left corners of the axes (relative axis
# coordinates), in the same font as the axis labels
for (panel,lab) in ((p1,"a)"),(p2,"b)"))
    f = Plots.guidefont(panel.subplots[1][:yaxis])
    Plots.annotate!(panel,(-0.1,1.02),
                    Plots.text(lab,Plots.font(f.family,14,
                                              f.color,:left,:bottom)))
end
p = Plots.plot(p1,p2;layout=(1,2),size=(800,400))
display(p)