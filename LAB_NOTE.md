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
