# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Discriminant contact in the two-component Camassa–Holm reduction

## Original statement

    What happens when a trajectory of the real reduction reaches the discriminant curve? Classify the local behavior at every point of phase space above that curve. For any solution in the real-eigenvalue region whose configuration tends to a point of the curve at a finite forward endpoint $T$, show that it has a unique two-sided Hamiltonian continuation as a germ at $T$, with the same values of $h$ and $f$. For each initial phase point on the curve, prove local existence and uniqueness with the same conservation law. Give the first nonzero term of the discriminant along each nonstationary germ and identify the stationary cases.
    
    Use canonical coordinates
    $$
    a=-\frac w2,\qquad d=\frac{w^2}{4}-z,\qquad
    \pi=-2p_1+2ap_2,\qquad \rho=-p_2.
    $$
    Set $Q(x)=c(x)/(x^2+1)$, and denote the values of $a,\pi,\rho$ at contact by $a_*,\pi_*,\rho_*$. The classification to establish is the following. Write the leading term in the form $d(T+s)=K s^k+o(s^k)$ with $K\ne 0$.
    
    - For $\pi_*\ne 0$, the order is $k=1$ and $K=\pi_*/2$.
    - For $\pi_*=0$, let $r$ be the least integer in $\{2,\dots,6\}$ for which $Q^{(r)}(a_*)\ne 0$. Establish that this integer exists. If $r=2$ or $\rho_*\ne 0$, then
      $$
      k=r,\qquad K=-\frac{Q^{(r)}(a_*)}{2r!}\left(\frac{\rho_*}{2}\right)^{r-2}.
      $$
      For $r=2$ the power of exponent zero equals one.
    - For $\pi_*=\rho_*=0$ and $r=3$, the order is $k=4$ and $K=Q^{(3)}(a_*)^2/576$.
    - For $\pi_*=\rho_*=0$ and $r\ge 4$, the phase trajectory is stationary near $T$.
    
    Since $w^2-4z=4d$, an odd order gives a crossing. At an even order the sign of $K$ determines the side of the curve occupied on both sides of the contact time.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, and Vladimir S. Matveev, Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry, first arXiv version, Page 34, Section Four point Five, Problem Twenty-Five, second sentence, on trajectories reaching the discriminant curve.

## Definitions and assumptions

    Let $c\in\mathbb R[\lambda]$ be monic of degree six with six distinct real roots, and let $m(\lambda)=\lambda^2+1$. On $T^*\mathbb R^2$, use the canonical coordinates $(w,z,p_1,p_2)$ and set
    $$
    M=\begin{pmatrix}-w&1\\-z&0\end{pmatrix},\qquad
    c(M)(M^2+I)^{-1}=g_1 M+g_2 I.
    $$
    The potential is defined on $(1-z)^2+w^2\ne 0$. The two commuting integrals are
    $$
    h=p_1p_2+\frac{w}{2}p_2^2+g_1,\qquad
    f=\frac{-p_1^2-2wp_1p_2+(z-w^2)p_2^2}{2}-g_2.
    $$
    Use the Hamiltonian flow of $h$ in its original time. Its real-eigenvalue region is $w^2-4z\ge 0$. The contact curve is the entire locus $w^2-4z=0$.
