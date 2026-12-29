const K_BASE = 64
const BASES = [bitrand(HV_DIMENSIONS) for _ in 1:K_BASE]
const STATES = rand(0:255, 256, K_BASE)
const FILMS = Dict{UInt8, BitVector}()
const NTH = nthreads(:default) + nthreads(:interactive)
const CONF = [zeros(Int, 256, 256) for _ in 1:NTH]
const B1S = [InputBatch(HV_DIMENSIONS, 1) for _ in 1:NTH]
function included(t::UInt8, k::Int)
    return STATES[Int(t)+1, k] >= 128
end
function bundle_film!(dst::BitVector, t::UInt8)
    acc = zeros(Int, HV_DIMENSIONS)
    n = 0
    for k in 1:K_BASE
        if included(t, k)
            acc .+= BASES[k]
            n += 1
        end
    end
    if n == 0
        acc .+= BASES[(Int(t) % K_BASE) + 1]
        n = 1
    end
    dst .= acc .>= cld(n, 2)
    return dst
end
function learn_film(t::UInt8)
    if !haskey(FILMS, t)
        FILMS[t] = BitVector(undef, HV_DIMENSIONS)
        bundle_film!(FILMS[t], t)
    end
    return FILMS[t]
end
function note_sample!(context, y, tm, x)
    tid = threadid()
    copyto!(view(B1S[tid], :, 1), x)
    pred = predict(tm, B1S[tid])[1]
    if pred != y
        CONF[tid][Int(pred)+1, Int(y)+1] += 1
    end
    return nothing
end
function encoder_epoch_update!()
    tot = zeros(Int, 256, 256)
    for c in CONF
        tot .+= c
        fill!(c, 0)
    end
    pairs = Tuple{Int,Int,Int}[]
    for a in 1:256, b in 1:256
        if tot[a,b] > 0
            push!(pairs, (tot[a,b], a, b))
        end
    end
    sort!(pairs, rev=true)
    touched = Set{UInt8}()
    for (cnt, a, b) in pairs[1:min(32, length(pairs))]
        ta = UInt8(a-1)
        for k in 1:K_BASE
            ia = included(ta, k)
            ib = included(UInt8(b-1), k)
            if ia && ib
                STATES[a, k] = clamp(STATES[a, k] - 3, 0, 255)
                push!(touched, ta)
            elseif !ia && !ib
                STATES[a, k] = clamp(STATES[a, k] + 3, 0, 255)
                push!(touched, ta)
            end
        end
    end
    for t in touched
        if haskey(FILMS, t)
            bundle_film!(FILMS[t], t)
        end
    end
    return nothing
end
function enc_report()
    ks = collect(keys(FILMS))
    ni = 0
    for t in ks
        ni += count(k -> included(t, k), 1:K_BASE)
    end
    sim = 0.0
    np = 0
    for i in 1:length(ks)
        for j in i+1:length(ks)
            sim += count(xor.(FILMS[ks[i]], FILMS[ks[j]])) / HV_DIMENSIONS
            np += 1
        end
    end
    println("enc: mean included=", round(ni/length(ks), digits=1), " mean hamming=", round(sim/np, digits=3))
    return nothing
end
