# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the game cordiality number of paths take each of zero and one infinitely often?

## Original statement

    Do infinitely many positive integers $n$ satisfy $c_g(P_n)=0$, and do infinitely many positive integers $n$ satisfy $c_g(P_n)=1$? Equivalently, for every nonnegative integer $B$, are there positive integers $n_0>B$ and $n_1>B$ such that $c_g(P_{n_0})=0$ and $c_g(P_{n_1})=1$?

## Source or original work

    Elliot Krop, Aryan Mittal, and Michael C. Wigal posed this question in The Cordiality Game and the Game Cordiality Number, Section Two, page five, Open Question One of the first arXiv version.

## Definitions and assumptions

    For a positive integer $n$, let $P_n$ be the finite simple path on $n$ vertices. Admirable moves first. On each turn the player selects one unlabeled vertex, with Admirable assigning label $0$ and Impish assigning label $1$. They alternate until every vertex is labeled. Each edge receives the sum of its endpoint labels modulo $2$. If $e_0$ and $e_1$ are the numbers of edges labeled $0$ and $1$, respectively, Admirable minimizes and Impish maximizes the terminal discrepancy $|e_1-e_0|$. The game cordiality number $c_g(P_n)$ is the value of this discrepancy under optimal play by both players.
