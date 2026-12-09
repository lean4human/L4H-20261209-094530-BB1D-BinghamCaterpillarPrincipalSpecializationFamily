# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A caterpillar family with equal third and unequal second principal specializations (Bingham et al., Remark 3.11, first question)

## Original statement

    For a composition $\alpha=(a_1,\ldots,a_\ell)$ with $a_1,a_\ell\ge 2$, let $C_\alpha$ be the caterpillar formed from a path on $\ell$ vertices by attaching $a_i-1$ leaves to its $i$th vertex. For a finite simple graph $G$, the $k$th principal specialization of its ordinary chromatic symmetric function is
    $$
    P_k(G;q)=\sum_{\substack{c\colon V(G)\to\{0,\ldots,k-1\}\\ c\ \mathrm{proper}}} q^{\sum_{v\in V(G)}c(v)}.
    $$
    
    For every positive integer $j$, set $\alpha_j=(5,j,j,4,3)$ and $\beta_j=(4,j,j,5,3)$. Do both of the following comparisons hold for every $j$?
    $$
    P_2(C_{\alpha_j};q)\ne P_2(C_{\beta_j};q),\qquad
    P_3(C_{\alpha_j};q)=P_3(C_{\beta_j};q).
    $$

## Source or original work

    Aram Bingham, Kyle Celano, Patricia Commins, Rosa Orellana, Jianping Pan, and Mary Claire Simone, Principal specializations of the t-chromatic symmetric function, arXiv:2610.31785v1 (22 October 2026). DOI 10.48550/arXiv.2610.31785. §3.2, Remark 3.11, first question on printed and PDF p. 9, following the definition of the phenomenon on p. 8 and the computation for j ≤ 7 on p. 9. Definition 2.1 on p. 4 defines the caterpillars. Definition 2.9 and equation (2.1) on p. 5 define the specialization.

## Definitions and assumptions

    A proper coloring assigns different colors to adjacent vertices. Some of the $k$ available colors may be unused. The value $j=1$ is allowed and gives zero leaves at each of the two middle blocks of size $j$. The comparisons are between formal polynomials in $\mathbb Z[q]$, whose coefficient inclusion in the paper's $\mathbb C[q]$ preserves and reflects equality.
