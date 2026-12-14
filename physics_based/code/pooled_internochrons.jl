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
export2IsoplotR(myrun,method,fit;fname="/home/pvermees/Desktop/LuHf_pooled.json")
p1 = KJ.internoplot(myrun,method,fit,"GWA_1";y0prior=3.55,sy0prior=0.05)
p2 = KJ.plot_averat_residuals(myrun[25],method,fit) # 12
p = Plots.plot(p1,p2;layout=(1,2),size=(800,400))
display(p)