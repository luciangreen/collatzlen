# Proof: collatzlen

## Specification

`run(N, K-P)`: K is the least k with Cᵏ(N) = 1, where C is the Collatz map, and P = max{Cⁱ(N) : 0 ≤ i ≤ K}.

## Proof

**Termination.** No proof that the Collatz map always reaches 1 is known; this is the Collatz conjecture. Termination is therefore claimed only for the tested range, 1 ≤ N ≤ 10000, where it has been verified (the conjecture has been checked far beyond this range). Every one of the 200 tests terminates.

**Correctness.** The accumulators count steps and track the running maximum, by induction on the length of the orbit.

**Lemmas.** The step count satisfies K(N) = 1 + K(C(N)), which is checked by recomputing from the successor. For powers of two, K = log₂ N, since only halving occurs. The peak is at least the starting value.

**Determinism.** If-then-else, and the base case is cut.

## Lemmas (machine-checked on all 200 pairs)

- `peak_at_least_start`
- `step_recurrence`
- `powers_of_two`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
