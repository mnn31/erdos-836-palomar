# Erdős Problem 836: r ≤ 2t for intersecting non-2-colourable hypergraphs

For [Erdős Problem 836](https://www.erdosproblems.com/836): let `t ≥ 2`. If `H` is a finite
intersecting family of `r`-element sets that is not 2-colourable and any two edges share at most
`t` vertices, then `r ≤ 2t`. This sharpens Price's `r ≤ 2t + 1` (equality: the Fano plane, `t = 1`).

`Challenge.lean` has the statement, `Solution.lean` the proof. Definitions and statement follow
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures).

Proofs and Lean formalization assisted with Claude (Anthropic).

```bash
lake exe cache get
lake build
```

Apache 2.0, see `LICENSE`.
