# TA-learned HDC encoder for Fuzzy-Pattern Tsetlin Machines
Gradient-free, error-signal-free learning of symbol hypervectors by Tsetlin automata (+/- credit), with freeze schedule. Full experiment log, failure map, and characterization included.
## Result (holdout next-char, full config)
random codes 46.37 (n=3) | hand-structured 47.00 (n=3) | TA-learned+freeze20 47.24 (n=3, separated, permutation p=0.05). Characterization: code similarity vs bigram co-occurrence -0.3694 (learned) vs -0.0206 (random) = confusion-aware discriminative separation.
## Read
ARTICLE.md (full note, Russian), LAB_NOTE.md (lab notebook), results.md (raw log), README_ENCODER.md (mechanism & files).
## Reproduce
Julia 1.13, CPU only. Dependency: BooBSD/Tsetlin.jl (place its src/ as src/). Then: julia -O3 -t auto examples/TEXT/train_freeze.jl ; julia -O3 -t auto eval_text.jl ; julia -O3 characterize_full.jl
## Status
Research note / first result. Not claimed: superiority over hand design, memory economy. Failure map of 11 variants included.
## License
MIT (code), CC-BY-4.0 (article).

## Archive
Zenodo: https://doi.org/10.5281/zenodo.25765105 (v0.1, archived record with code, log, failure map and article).

README_ADDENDUM.md

## Обновление v0.2 (2027-01-02)

- Пространство стратегий закрыто полностью: один позитив (v1 freeze), ~24 негатива/шума. ARTICLE.md, LAB_NOTE.md и results.md обновлены финальными дополнениями.
- Перекалибровка линейки: истинное среднее v1 на прокси = 36.25 (n=10); одиночный референс 36.98 был удачным жребием. Финальные сравнения - парные средние.
- Продолжение работы - объединённая статья трёх исследований (энкодер; порядок и пластика; путаемый алфавит): https://github.com/Pavel-Opryatov/tsetlin-binary-credit
- Лицензии уточнены: код MIT (LICENSE), статья CC-BY-4.0 (LICENSE-DOCS.md), встроенная библиотека Tsetlin.jl (Artem Hnilov, MIT) - THIRD_PARTY_NOTICES.md.
