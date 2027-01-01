# Lab note: Tsetlin-automata-learned HDC codes (session 1)
## Mechanism
Dictionary of 64 random base bit-rows; one TA (0-255, include>=128) per (symbol, base); symbol code = majority of included bases; credit v1 = global +/- tallied over 4 random context positions per example, stepped per epoch (div 200, cap 4); encoder frozen after epoch 20; clauses = Artem FPTM unchanged.
## Results (holdout next-char, 15898 contexts)
baseline random 64cl: 46.37 (n3) | hand-struct 64cl: 47.00 (n3) | TA-freeze 64cl: 47.24 (n3, separated, p=0.05) | TA-moving 64cl: 45.58 | random 32cl: 44.95 (n3) | TA-freeze 32cl: 45.19 (n3) | TA-ablation-sparse 64cl: ~44.16 (n2) | TA-strong-step+warmup40 64cl: 46.34
## Findings
1 plasticine load-bearing (MNIST LF curve). 2 encoder matters. 3 TA-learned codes > random, = hand, reproducible structure (included ~19.5/64, hamming ~0.40). 4 motion destabilizes clauses; freeze fixes; freeze benefit experience-budget dependent. 5 advantage vanishes at half clause budget (capacity-bound); no memory economy yet. 6 sparse local ablation worse than dense global +/-; strong steps + long warmup cancel gain. 7 two measurement artifacts caught; fast proxy retired by sign-inversion rule.
## Not claimed
superiority over hand design; memory economy; paper-grade novelty pending full reads of Blakely 2408.16620 and Kirby Simple Encoder Training and Artem review.
## Next session
fast MNIST proxy for encoder mechanics (seconds/run); warmup schedule as function of experience; credit-density middle ground; economy retry only if stronger codes found; read neighbors; ask Artem.
# Session 2 addendum
proxy2 validated for freeze-sign only; not transferable for fine levers (40k sign inversion; warmup optimum mismatch).
Screened and closed: step size (mid 35.10), warmup fraction (w30 35.70, w70 36.01), ablation density 100 (36.12), economy@32 proxy2 (freeze32 35.84 < base32 36.46), data 40k (gap -0.56 inverted), v3 state-band (35.29), v4 advantage-normalized credit (35.72). Full w50 45.61 (over-prune included 11).
UNIFYING INSIGHT: selection depth has capacity-dependent optimum; deeper-than-optimum pruning always worse; v1 credit does not adapt depth -> inclusion-bias and over-pruning are two faces of same flaw.
Best full remains v1 freeze20 = 47.24 (n3, separated vs baseline 46.37, parity hand-struct 47.00).
v5 hypothesis: count-homeostasis (included per symbol kept in [16,32]) to make depth explicit.
# Characterization
Learned code similarity correlates NEGATIVELY with bigram co-occurrence (-0.2402 proxy2) vs random -0.0251: the +/- credit discovers confusion-aware discriminative separation, not linguistic similarity. Hand-struct improves via similarity grouping; TA-encoder via separation; both beat random. Pre-registered similarity hypothesis corrected by data.
Contribution package: (1) gradient-free error-signal-free TA-learned HDC encoder; (2) measured +0.87 over random at equal budget, parity hand-design, n=3 separated; (3) failure map v2-v11 + knobs; (4) unifying depth-optimum insight; (5) discriminative-separation characterization. Not claimed: superiority over hand design, memory economy, paper-grade novelty pending neighbor full reads and Artem review.
# Full confirmation
freeze20 full rerun: included 18.6, hamming 0.407 (reproducible). Characterization at full: corr learned vs bigram -0.3694 vs random -0.0206 -> discriminative separation confirmed, stronger than proxy2 (-0.2402).
FINAL PACKAGE: mechanism (TA-learned HDC codes, +/- credit, freeze) + effect (47.24 vs 46.37 n3 separated, parity hand 47.00) + failure map (v2-v11, knobs) + depth-optimum insight + discriminative-separation characterization. Workshop-note level; not claimed: > hand design, memory economy, paper-grade novelty pending neighbor reads + Artem review.
# Mechanism branch closure
v12 base-level credit 35.87 (over-prune), v13 dense contrastive 37.52 then repeats 36.2/36.9 (sign unstable), v14 depth-adaptive 35.75 (depth controlled, quality worse). Strategies A (confusion-pair) 31.13 and B (dual-axis) sign-unstable also closed. Final: 1 positive v1 freeze (full 47.24 n3 separated; proxy2 36.98), 16 negatives. Unifying insight holds: v1 global credit sits at depth optimum; addressable or homeostatic credits shift depth or quality away from optimum. Depth control != quality control.
Public record: GitHub Pavel-Opryatov/ta-learned-hdc-encoder, Pages article, Zenodo DOI 10.5281/zenodo.25765105.
# Final closure
v15 margin credit 35.28 (magnitude amplifies step, over-prune), v16 weighted majority 36.10 (same depth, worse geometry), C1 hybrid init 35.17 (extreme init = near-frozen groups), B3 block64 sign-unstable + block16 equal-budget 35.72 (granularity no gain), D1 slow two-timescale 36.73, D2 per-symbol freeze 35.64. All below or at reference within noise.
Final: 1 positive v1 freeze (full 47.24 n3 separated p=0.05; proxy2 36.98), ~22 negatives + knobs. Unifying insight: v1 global credit sits at capacity-dependent depth optimum; addressable/homeostatic/magnitude/geometry changes shift away from it. v1 is the measured local optimum of this design space.
Second work (order + plasticity) closed negative with mirror insight: position = identity, not similarity.
External review (DeepSeek) triaged: half its list = our measured negatives; new items tested (margin, blocks, init, slow, adapt) all negative; memory-axis items (4-bit states, event updates) deferred to economy claim.
# Strategy-space closure
Doors: 2 learned-dictionary 35.17 (diversity collapse ham0.253), 4 equal-memory 4bit block32 36.73 (minus), 3 clause-routing 35.81 (depth miscalibration), 1 resolution: block64 n10 36.48 vs v1 n10 36.25 diff+0.22 noise; contr n10 36.41 diff+0.16 noise. Ruler recalibrated: true v1 proxy mean 36.25; single-run 36.98 was high draw. Final: 1 positive v1 freeze; v1 = measured local optimum; no strategy merits separate article.
Next: different task (confusable-alphabet noisy channel) in clean folder tsetlin_confusion.
