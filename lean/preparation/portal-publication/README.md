# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Day–Sarkar conjecture on sparse extremal homomorphism densities

## Original statement

    Let $G$ be any finite labelled simple graph on $v$ vertices. For every nonempty finite simple host graph $H$ on $n$ vertices with $e(H)$ edges, let $\operatorname{hom}(G,H)$ count all adjacency-preserving maps from $V(G)$ to $V(H)$. Let $\mathcal H$ be the class of all nonempty finite simple graphs. Define the profile
    $$P(G)=\overline{\left\{\left(\frac{2e(H)}{n^2},\frac{\operatorname{hom}(G,H)}{n^v}\right):H\in\mathcal H,\ n=|V(H)|\right\}}.$$
    For $\beta\in[0,1]$, define the upper profile boundary by
    $$f(G,\beta)=\sup\{u\in\mathbb R:(\beta,u)\in P(G)\}.$$
    
    For $\beta,q\in[0,1]$, let $T_n^e(q)$, with $e=\beta n^2/2$, be the asymptotic three-class graph family with yellow, red and blue vertex proportions
    $$y=\sqrt\beta\,q,\qquad r=1-\sqrt{1-\beta(1-q^2)},\qquad b=\sqrt{1-\beta(1-q^2)}-\sqrt\beta\,q.$$
    The yellow and red classes span cliques, the blue class is independent, and the red class is joined completely to each other class. There are no yellow-to-blue edges. Rounding the class sizes to integers does not affect the limiting density
    $$t(G,T_n^e(q))=\lim_{n\to\infty}\frac{\operatorname{hom}(G,T_n^e(q))}{n^v}.$$
    Equivalently, by Lemma One of the source, set $w_0=r$, $w_1=y$ and $w_2=b$. Then this limit equals
    $$D_G(\beta,q)=\sum_{\substack{c:V(G)\to\{0,1,2\}\\ c(i)+c(j)\le 2\quad(\forall\,ij\in E(G))}}\ \prod_{i\in V(G)}w_{c(i)}.$$
    Define the optimized three-class density
    $$f_T(G,\beta)=\sup_{0\le q\le 1}D_G(\beta,q).$$
    
    Day and Sarkar's Conjecture Three asserts that, for every such graph $G$,
    $$\lim_{\beta\to0^+}\frac{f(G,\beta)}{f_T(G,\beta)}=1.$$

## Source or original work

    A. Nicholas Day and Amites Sarkar, On a Conjecture of Nagy on Extremal Densities, SIAM Journal on Discrete Mathematics, volume 35, issue 1, pages 294–306, 2021. DOI 10.1137/19M1296525. First preprint, 2019. Section Five, printed page fourteen of the first preprint, Conjecture Three. The profile and its upper boundary are defined on printed page thirteen, the three-class optimum on page fourteen, the graph construction in Section Two on page four, and the density formula in Lemma One of Section Three on page five.

## Definitions and assumptions

    The pattern graph is fixed before taking the sparse limit. Graphs are finite, undirected and simple, and the pattern graph may be disconnected or have isolated vertices. The host graphs range over every positive finite order, and homomorphisms may identify nonadjacent vertices. The closure in the profile is the ordinary Euclidean closure. The parameter $q$ is optimized separately at each density over the entire closed interval $[0,1]$. For every $\beta\in(0,1]$ the denominator is positive, since the all-yellow term at $q=1$ contributes $(\sqrt\beta)^v>0$. Thus the asserted asymptotic equivalence means that for every $\varepsilon>0$ there exists $\delta>0$ such that for every $0<\beta\le 1$ with $\beta<\delta$, the absolute difference between the displayed ratio and one is less than $\varepsilon$.
