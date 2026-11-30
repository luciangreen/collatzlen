%% collatzlen - Collatz trajectory length and peak
%% Based on: Time Travel (orbits), Immortality, VisSim
%% Author: Lucian Green, with Claude (Opus 5.5)

run(N, Steps-Peak) :- orbit(N, 0, N, Steps, Peak).

orbit(1, K, M, K, M) :- !.
orbit(N, K0, M0, K, M) :-
    ( N mod 2 =:= 0 -> N1 is N // 2 ; N1 is 3*N + 1 ),
    K1 is K0 + 1, M1 is max(M0, N1), orbit(N1, K1, M1, K, M).
