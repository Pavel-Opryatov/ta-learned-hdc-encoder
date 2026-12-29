# Encoder add-on: Tsetlin-automata-learned symbol codes for FPTM+HDC
## Mechanism
Dictionary of K=64 random base bit-rows (shared). One Tsetlin automaton (state 0-255, include>=128) per (symbol, base). Symbol code = bit-wise majority of included bases. Credit v1: per example, 4 random context positions tallied +/- by prediction correctness; per epoch net stepped (div 200, cap 4); encoder frozen after epoch 20 (full config). Clauses and fuzzy voting = Artem FPTM unchanged.
## Files
encoder.jl (v1), encoder2/encoder_dense (local ablation), encoder_strong/mid/band/adv/count (variants, all negative), train_freeze.jl (best full), train_*_fast*.jl (proxy2 screens), config_fast*.jl, eval_text.jl / eval_fast.jl (rulers).
## Results (holdout next-char)
full: random 46.37 n3 | hand 47.00 n3 | TA-freeze20 47.24 n3 (separated p=0.05) | moving 45.58 | w50 45.61 | strong 46.34 | 32cl random 44.95 / TA 45.19 n3 | ablation ~44.16 n2. proxy2 screens: see results.md.
## Failure map & insight
motion destabilizes clauses (freeze fixes; benefit experience-budget dependent); advantage vanishes at half clause budget; local ablation worse than dense global +/-; strong steps / long warmup / state-band / advantage-norm / count-band all worse. Unifying: selection depth has capacity-dependent optimum; credit does not adapt depth.
## Open questions for Artem
Has TA-learned HDC encoding been done? Credit via LF-c without ablation? Depth-adaptive credit?
# Characterization (confirmed at full)
Learned code similarity vs bigram co-occurrence: -0.3694 (full), -0.2402 (proxy2); random control -0.0206 / -0.0251. The +/- credit discovers confusion-aware discriminative separation: frequent neighboring letters are pushed APART in code space, rare neighbors may share structure. Not similarity coding. Hand-struct improves via similarity grouping; TA-encoder via separation; both beat random.
