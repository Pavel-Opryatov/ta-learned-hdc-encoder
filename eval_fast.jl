include("src/Tsetlin.jl")
include("examples/TEXT/config_fast.jl")
include("examples/TEXT/HDC.jl")
using .Tsetlin: load, predict, accuracy, InputBatch, InputVector
using Serialization: deserialize
hvectors, shift_hvectors = deserialize(HV_PATH)
tm = load(TM_PATH)
test = corpus[TRAIN_SIZE+1:end]
starts = 1:7:(length(test)-CONTEXT_SIZE-1)
n = length(starts)
batch = InputBatch(HV_DIMENSIONS, n)
ys = Vector{UInt8}(undef, n)
buf = zeros(BUNDLE_ACC_TYPE, HV_DIMENSIONS)
s1 = BitVector(undef, HV_DIMENSIONS)
s2 = BitVector(undef, HV_DIMENSIONS)
for (k, st) in enumerate(starts)
    hv = gen_context_hvector!(buf, s1, s2, @view(test[st:st+CONTEXT_SIZE-1]), hvectors, shift_hvectors)
    copyto!(view(batch, :, k), InputVector(hv, copy=false))
    ys[k] = test[st+CONTEXT_SIZE]
end
println("holdout contexts: ", n)
println("holdout next-char accuracy: ", accuracy(predict(tm, batch), ys))
