const K_BASE = 64
const BASES = [bitrand(HV_DIMENSIONS) for _ in 1:K_BASE]
const STATES = rand(0:255, 256, K_BASE)
const FILMS = Dict{UInt8, BitVector}()
const CNT = [zeros(Int, 256, 2) for _ in 1:(nthreads(:default) + nthreads(:interactive))]
const B1S = [InputBatch(HV_DIMENSIONS, 1) for _ in 1:(nthreads(:default) + nthreads(:interactive))]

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
        k0 = (Int(t) % K_BASE) + 1
        acc .+= BASES[k0]
        n = 1
    end
    thr = cld(n, 2)
    dst .= acc .>= thr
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
    copyto!(view(B1S[threadid()], :, 1), x)
    pred = predict(tm, B1S[threadid()])[1]
    ok = (pred == y) ? 1 : 2
    c = CNT[threadid()]
    L = length(context)
    for _ in 1:4
        t = context[rand(1:L)]
        c[Int(t)+1, ok] += 1
    end
    return nothing
end
function encoder_epoch_update!()
    tot = zeros(Int, 256, 2)
    for c in CNT
        tot .+= c
        fill!(c, 0)
    end
    for t in 0:255
        net = tot[t+1, 1] - tot[t+1, 2]
        app = tot[t+1, 1] + tot[t+1, 2]
        app == 0 && continue
        step = clamp(div(net, 200), -4, 4)
        step == 0 && continue
        changed = false
        for k in 1:K_BASE
            if included(UInt8(t), k)
                STATES[t+1, k] = clamp(STATES[t+1, k] + step, 0, 255)
                changed = true
            end
        end
        cnt = count(k -> included(UInt8(t), k), 1:K_BASE)
        if cnt < 16
            ex = sort([k for k in 1:K_BASE if !included(UInt8(t), k)], by = k -> STATES[t+1, k], rev = true)
            for k in ex[1:min(16 - cnt, length(ex))]
                STATES[t+1, k] = 140
                changed = true
            end
        elseif cnt > 32
            inc = sort([k for k in 1:K_BASE if included(UInt8(t), k)], by = k -> STATES[t+1, k])
            for k in inc[1:min(cnt - 32, length(inc))]
                STATES[t+1, k] = 110
                changed = true
            end
        end
        if changed && haskey(FILMS, UInt8(t))
            bundle_film!(FILMS[UInt8(t)], UInt8(t))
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
