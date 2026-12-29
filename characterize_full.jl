include("examples/TEXT/config.jl")
using Serialization: deserialize
using Random
hv, sh = deserialize(HV_PATH)
corpus = read(CORPUS_PATH)
ks = sort(collect(keys(hv)))
function bigram_stats(corpus, ks)
    idx = Dict{UInt8, Int}(k => i for (i, k) in enumerate(ks))
    M = zeros(Float64, length(ks), length(ks))
    for i in 1:length(corpus)-1
        a = get(idx, corpus[i], 0)
        b = get(idx, corpus[i+1], 0)
        if a > 0 && b > 0
            M[a, b] += 1
            M[b, a] += 1
        end
    end
    return M
end
function corr_codes(codes, ks, M)
    xs = Float64[]
    ys = Float64[]
    for i in 1:length(ks)
        for j in i+1:length(ks)
            sim = 1.0 - count(xor.(codes[ks[i]], codes[ks[j]])) / length(codes[ks[i]])
            push!(xs, sim)
            push!(ys, log(1 + M[i, j]))
        end
    end
    mx = sum(xs)/length(xs)
    my = sum(ys)/length(ys)
    num = sum((xs .- mx) .* (ys .- my))
    den = sqrt(sum((xs .- mx).^2) * sum((ys .- my).^2))
    return num/den
end
M = bigram_stats(corpus, ks)
Random.seed!(1)
rand_codes = Dict{UInt8, BitVector}(k => bitrand(HV_DIMENSIONS) for k in ks)
println("corr learned codes vs bigram: ", round(corr_codes(hv, ks, M), digits=4))
println("corr random codes vs bigram: ", round(corr_codes(rand_codes, ks, M), digits=4))
