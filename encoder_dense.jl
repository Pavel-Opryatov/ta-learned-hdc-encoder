const K_BASE = 64
const BASES = [bitrand(HV_DIMENSIONS) for _ in 1:K_BASE]
const STATES = rand(0:255, 256, K_BASE)
const FILMS = Dict{UInt8, BitVector}()
const NTH = nthreads(:default) + nthreads(:interactive)
const PCNT = zeros(Int, NTH)
const SCR = [(zeros(Float32, HV_DIMENSIONS), BitVector(undef, HV_DIMENSIONS), BitVector(undef, HV_DIMENSIONS)) for _ in 1:NTH]
const B1S = [InputBatch(HV_DIMENSIONS, 1) for _ in 1:NTH]
function included(t::UInt8, k::Int)
    return STATES[Int(t)+1, k] >= 128
end
function bundle!(dst::BitVector, t::UInt8, skip::Int)
    acc = zeros(Int, HV_DIMENSIONS)
    n = 0
    for k in 1:K_BASE
        if k != skip && included(t, k)
            acc .+= BASES[k]
            n += 1
        end
    end
    if n == 0
        k0 = (Int(t) % K_BASE) + 1
        if k0 != skip
            acc .+= BASES[k0]
            n = 1
        end
    end
    if n == 0
        fill!(dst, false)
        return dst
    end
    dst .= acc .>= cld(n, 2)
    return dst
end
function learn_film(t::UInt8)
    if !haskey(FILMS, t)
        FILMS[t] = BitVector(undef, HV_DIMENSIONS)
        bundle!(FILMS[t], t, 0)
    end
    return FILMS[t]
end
function note_sample!(context, y, tm, x, hvectors, shift_hvectors)
    tid = threadid()
    copyto!(view(B1S[tid], :, 1), x)
    pred = predict(tm, B1S[tid])[1]
    PCNT[tid] += 1
    if PCNT[tid] % 100 == 0
        L = length(context)
        t = context[rand(1:L)]
        ks = [k for k in 1:K_BASE if included(t, k)]
        if !isempty(ks)
            k = ks[rand(1:length(ks))]
            bundle!(FILMS[t], t, k)
            acc, s1, s2 = SCR[tid]
            hv = gen_context_hvector!(acc, s1, s2, context, hvectors, shift_hvectors)
            copyto!(view(B1S[tid], :, 1), InputVector(hv, copy=false))
            pabl = predict(tm, B1S[tid])[1]
            if pred == y
                step = (pabl == y) ? -2 : 2
            else
                step = (pabl == y) ? -2 : 0
            end
            if step != 0
                STATES[Int(t)+1, k] = clamp(STATES[Int(t)+1, k] + step, 0, 255)
            end
            bundle!(FILMS[t], t, 0)
        end
    end
    return nothing
end
function encoder_epoch_update!()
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
