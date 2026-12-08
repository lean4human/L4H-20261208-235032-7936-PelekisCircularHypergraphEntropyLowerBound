# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Christos Pelekis’s Conjecture 4.1 on the entropy lower bound for circular hypergraphs

## Original statement

    For integers $n>r\ge3$, let $\mathcal C_{n,r}$ be the hypergraph on $\mathbb Z/n\mathbb Z$ with the $n$ edges $\{i,i+1,\ldots,i+r-1\}$, one for each $i\in\mathbb Z/n\mathbb Z$. Orient each edge independently toward a uniformly chosen vertex of that edge. Let $X_{\mathcal C_{n,r}}$ be the number of vertices with positive in-degree.
    
    For each fixed integer $r\ge3$, does there exist a real constant $C_r$ depending only on $r$ such that for every integer $n>r$,
    $$\mathrm H(X_{\mathcal C_{n,r}})\ge \tfrac12\log_2(n/r)-C_r.$$

## Source or original work

    Christos Pelekis, “On the Shannon entropy of the number of vertices with zero in-degree in randomly oriented hypergraphs”, arXiv:1808.04166v1 (2018). Christos Pelekis, “On the Shannon entropy of the number of vertices with zero in-degree in randomly oriented hypergraphs”, Le Matematiche 74(1) (2019), pp. 119–130. DOI 10.4418/2019.74.1.8. arXiv:1808.04166v1, §4, Conjecture 4.1, p. 10. Le Matematiche 74(1), §4, printed p. 129 (PDF p. 11). The entropy and orientation conventions are in §1.

## Definitions and assumptions

    The Shannon entropy in bits is $\mathrm H(X)=-\sum_{k=0}^n p_k\log_2 p_k$, where $p_k=\Pr(X=k)$ and $0\log_2 0=0$. The ratio $n/r$ is a real quotient.
