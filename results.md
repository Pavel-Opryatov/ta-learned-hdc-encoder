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
strategy A confusion-pair credit proxy2 31.13 DEAD (sparse pairs, collateral damage, included 32.3 ham0.333)
strategy B dual-axis proxy2 37.43 > ref 36.98 (+0.45, n=1, included 27.8 ham0.348); amendment: repeats for sign before full confirm
strategy B dual-axis repeats 36.7/35.0 vs ref 36.98/36.83 -> sign unstable DEAD; A,B closed; pivot to accuracy-budget screens (epochs/clauses/context)
v13 contrastive repeats 36.2/36.9 -> mean 36.87 < ref 36.905 DEAD; v14 depth-adaptive credit next
v14 depth-adaptive credit proxy2 35.75 DEAD (depth in corridor 24.4 but quality worse); MECHANISM BRANCH CLOSED: 1 positive (v1 freeze), 16 negatives; depth != quality confirmed again
v15 margin credit 35.28 DEAD (over-prune 20.4, magnitude signal amplifies step) | v16 weighted majority 36.10 DEAD (same depth 28.7, worse quality: confidence weighting distorts majority); next C1 init, B3 blocks
C1 hybrid init 35.17 DEAD (extreme init states = near-frozen groups = dual-axis pattern) | B3 block64 37.19 (+0.21, depth at optimum 0.46) plus-sign -> repeats; fairness: block64 = 4x automata -> block16 equal-budget screen
B3 block64 repeats 35.98/37.87 mean 37.01 ~ ref 36.905 sign unstable DEAD; block16 equal-budget 35.72 DEAD (granularity no gain at equal automata); C1 init DEAD; last screens D1 slow-move, D2 per-symbol freeze
D1 slow two-timescale 36.73 DEAD | D2 per-symbol adaptive freeze 35.64 DEAD; DESIGN SPACE EXHAUSTED: ~22 mechanism variants + knobs, 1 positive (v1 freeze); v1 = measured local optimum of design space
door2 learned dictionary 35.17 DEAD (slot contents collapse diversity ham0.253) | door4 block32 4bit equal-memory 36.73 DEAD (minus sign); door3 clause-routing credit next
door3 clause-routing credit 35.81 DEAD (routing weights amplify per-symbol credit, break depth calibration; noisy attribution); door1 resolution screen: block64 vs v1 paired n=10
door1 resolution: block64 n10 36.48 vs v1 n10 36.25 diff +0.22 < 0.3 -> NOISE CLOSED; RULER RECALIBRATION: true v1 proxy mean 36.25, earlier single-run 36.98 was high draw; several below-ref verdicts were vs inflated ref; contr (mean3 36.87) deserves fair n10 recheck
door1 contr n10 36.41 vs v1 36.25 diff +0.16 < 0.3 -> NOISE CLOSED; STRATEGY SPACE FULLY EXHAUSTED: 1 positive v1 freeze, ~24 negatives/noise, true v1 proxy mean 36.25; moving to a different task
