baseline: random films | smoke 100ep x 100k | holdout next-char acc 0.46496 | ~9.6 s/epoch | words by ep40
struct films (seed1) | smoke 100ep x 100k | holdout acc 0.47251 | 15:10
baseline#2 0.46239 (17:25) | struct#2 0.46855 (15:34)
baseline#3 0.46389 (16:11) | struct#3 0.46899 (15:36) | GATE OPEN p=0.05 n=3
learn#1 0.15165 ARTIFACT (eval paired final model with initial films), not a result
learn#1 valid 0.45578 (27:45) | BELOW baseline -> v1 negative at this budget
freeze#1 0.47031 (26:54) | enc included 19.7 hamming 0.402 | ~= struct, > baseline
freeze#2 0.47446 (26:46) inc19.6 ham0.402 | freeze#3 0.47232 (29:18) inc19.4 ham0.401 | FREEZE>BASELINE p=0.05 n=3; ~=struct
freeze32: 0.44987/0.45314/0.45264 mean 45.19 | BELOW baseline64 -> economy bet FAILED at this budget | enc inc~18 ham~0.41 stable
base32: 0.44892/0.45188/0.44779 mean 44.95 | 2x2 complete: encoder adv +0.87@64 (sep), +0.24@32 (not sep) -> capacity-bound at 32
proxy RETIRED: moving-fast 33.65 > freeze 32.56 > base 32.45 (sign inverted vs full) | hypothesis: freeze needs sufficient warmup experience
strong64 0.46339 (21:02) ~= baseline -> enhancement failed; SESSION CLOSED, consolidation
40k proxy2: base 38.16 vs v1 37.60 -> gap inverted (-0.56); v1 credit has inclusion-bias as accuracy grows; freeze caps drift; data lever CLOSED
w50 full 0.45610 (24:51) inc11.0 ham0.458 -> over-pruning; BEST FULL = v1 freeze20 47.24 n3; lever queue EXHAUSTED
v3 band proxy2 35.29 < ref 36.98 -> DEAD; state-range homeostasis does not fix selection quality
v4 adv proxy2 35.72 < ref 36.98 DEAD | UNIFYING INSIGHT: all deeper-than-optimum pruning worse; optimum depth scales with capacity/data; credit mechanisms do not adapt depth
v5 count-homeostasis proxy2 36.11 < ref 36.98 DEAD | SESSION CLOSED: best full v1 freeze20 47.24 n3; mechanism variants v2-v5 all negative; failure map complete
v6 penalty-only proxy2 33.18 < ref 36.98 DEAD (over-prune included 18.1)
v7 freq-norm proxy2 35.95 < ref 36.98 DEAD (under-prune included 31.7)
v8 shared-protection proxy2 36.40 DEAD | v9 recency proxy2 37.24 > ref 36.98 (first positive sign, same depth 28.5 -> quality gain); amendment: repeats for sign before full confirm
v9 recency repeats 36.09/35.65 vs ref 36.83/36.98 -> sign unstable, DEAD; CREDIT BRANCH CLOSED v2-v9; proxy2 noise ref~0.15
v10 sparse 36.01 / v11 densecode 36.00 vs ref 36.98 DEAD; CHEAP AXES EXHAUSTED (credit v2-v9, density v10-v11, knobs, homeostasis); best v1 freeze20 full 47.24 n3
CHARACTERIZATION proxy2: corr learned vs bigram -0.2402 vs random -0.0251 -> codes are CONFUSION-AWARE DISCRIMINATIVE (separate frequent neighbors), NOT similarity codes; hypothesis direction corrected
FULL characterization: corr learned -0.3694 vs random -0.0206 -> confusion-aware separation CONFIRMED at full; freeze20 reproduced inc18.6 ham0.407 (27:34)
