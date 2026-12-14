using KJ, Plots, Measures, LaTeXStrings, Infiltrator, Statistics, LinearAlgebra

default(;fontfamily="Computer modern",label="")
scalefontsizes(1.0)

function add_panel_number!(p,label;yf=1.0)
    xm, xM = xlims(p)
    ym, yM = ylims(p)
    Plots.annotate!(xm-(xM-xm)/8, yf*yM, text(label, :right, fs), :black)
end

cd(@__DIR__)
test_path = pkgdir(KJ, "test/data")
output_dir = joinpath("..", "figures")

include("MDC.jl")
savefig(joinpath(output_dir, "MDC.pdf"))

include("WC1.jl")
savefig(joinpath(output_dir, "WC1.pdf"))

include("ReOs.jl")
savefig(joinpath(output_dir, "ReOs.pdf"))

include("Neptune.jl")
savefig(joinpath(output_dir, "Neptune.pdf"))

include("internochron.jl")
savefig(joinpath(output_dir, "internochron.pdf"))

include("pooled_internochrons.jl")
savefig(joinpath(output_dir, "pooled_internochrons.pdf"))

TUI(logbook="LuHf.log")