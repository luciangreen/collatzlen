# collatzlen

Collatz trajectory length and peak

Counts the steps it takes the Collatz map (n/2 if n is even, 3n+1 if odd) to reach 1, and the highest value reached on the way. It is run on every starting value up to 10000.

Based on: Time Travel (orbits), Immortality, VisSim

## Usage

```prolog
?- consult('collatzlen.pl').

?- run(1, Out).
Out = 0-1.

?- run(2, Out).
Out = 1-2.

?- run(3, Out).
Out = 7-16.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `collatzlen.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
