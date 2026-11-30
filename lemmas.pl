% Machine-checked lemmas for collatzlen: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(peak_at_least_start).
lemma_name(step_recurrence).
lemma_name(powers_of_two).

lemma(peak_at_least_start, N, _-P) :- P >= N.
lemma(step_recurrence, N, K-_) :- ( N =:= 1 -> K =:= 0 ; ( N mod 2 =:= 0 -> N1 is N // 2 ; N1 is 3*N + 1 ), run(N1, K1-_), K =:= K1 + 1 ).
lemma(powers_of_two, N, K-_) :- ( N /\ (N - 1) =:= 0 -> K =:= msb(N) ; true ).
