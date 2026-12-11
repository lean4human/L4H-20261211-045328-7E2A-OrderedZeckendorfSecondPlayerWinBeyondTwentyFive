# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can Player Two force a win in the ordered Zeckendorf game beyond twenty-five?

## Original statement

    Is there a positive integer $n>25$ such that Player Two can force a win from the ordered list of $n$ copies of $F_1$, with Player One moving first? A winning strategy must succeed against every sequence of legal choices made by Player One.
    
    The authors report that $n=18$ was the sole second-player win found in their simulations through $n=25$. The question asks whether another such size occurs beyond that range.

## Source or original work

    Ivan Bortnovskyi, Michael Lucas, Steven J. Miller, Iana Vranesko, Ren Watson, and Cameron White, The Ordered Zeckendorf Game, arXiv version two, 2026. The second question in the Optimal Strategy Characterization item in Section Five, page fourteen. The rules appear in Definition One dot Two on page three. The simulations are described in Section Four on page thirteen.

## Definitions and assumptions

    Let $F_1=1$, $F_2=2$, and $F_{i+2}=F_{i+1}+F_i$ for every $i\geq 1$. A state is an ordered list of these Fibonacci numbers. Players alternate turns. A player with no legal move loses, so the last mover wins. The five legal moves replace the indicated adjacent pair in place, preserving the order of all entries outside it.
    
    1. Merge $(F_i,F_{i+1})\to F_{i+2}$ for $i\geq 1$.
    2. Merge ones $(F_1,F_1)\to F_2$.
    3. Split $(F_i,F_i)\to (F_{i-2},F_{i+1})$ for $i>2$.
    4. Split twos $(F_2,F_2)\to (F_1,F_3)$.
    5. Switch $(F_i,F_j)\to (F_j,F_i)$ for $i>j$.
    
    A state with no legal move is terminal. Every play terminates by the authors' termination theorem.
