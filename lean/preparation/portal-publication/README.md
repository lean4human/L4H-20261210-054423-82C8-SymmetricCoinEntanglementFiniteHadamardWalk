# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Symmetric-coin maximality of full-mode entanglement in Hadamard walks on finite circles

## Original statement

    For an integer $P\ge 1$, let $I=\{0,1\}\times\mathbb{Z}/P\mathbb{Z}$ be the set of modes of a one-photon quantum walk on a circle. Each step applies the Hadamard gate $H=\frac{1}{\sqrt{2}}\begin{pmatrix}1&1\\1&-1\end{pmatrix}$ to the coin and then shifts the coin-$0$ component one site to the left and the coin-$1$ component one site to the right, modulo $P$. Write $T$ for this step. For a normalized coin $c=(\alpha,\beta)$ initially localized at position $0$, let $\lambda_{P,n,c}=T^n(c\otimes|0\rangle)$ be the resulting mode amplitudes after $n$ steps.
    
    For a mode amplitude family $\lambda$, write $|\psi_\lambda\rangle=\sum_{k\in I}\lambda_k|1_k\rangle$, where $|1_k\rangle$ has one photon in mode $k$ and vacuum in every other mode. The geometric entanglement across the individual modes is
    $$
    E_g(\lambda)=1-\sup_{\substack{z_k\in\mathbb{C}^2,\ \|z_k\|=1\\ k\in I}}\left|\left\langle \bigotimes_{k\in I}z_k \,\middle|\, \psi_\lambda\right\rangle\right|^2 .
    $$
    The two coordinates of each local factor $z_k$ are the vacuum and one-photon amplitudes.
    
    Does the symmetric initial coin $c_*=(1,i)/\sqrt{2}$ maximize this entanglement for every circle size and every time? Equivalently, does
    $$
    E_g(\lambda_{P,n,c})\le E_g(\lambda_{P,n,c_*})
    $$
    hold for every $P\ge 1$, every integer $n\ge 0$, and every $c=(\alpha,\beta)\in\mathbb{C}^2$ with $|\alpha|^2+|\beta|^2=1$?

## Source or original work

    Emil K. F. Donkersloot, René Sondenheimer and Jan Sperling, Multipartite entanglement dynamics in quantum walks, arXiv:2603.24679v1 (25 March 2026), DOI 10.48550/arXiv.2603.24679. §III C 2, “Arbitrary localized initial conditions”, printed p. 8, right column, final paragraph.

## Definitions and assumptions

    One photon starts at position $0$ with a unit coin in $\mathbb{C}^2$. The circle has $P\ge 1$ sites and periodic boundary conditions. The time $n$ is a nonnegative integer. Each coin–position mode is a separate tensor factor.
