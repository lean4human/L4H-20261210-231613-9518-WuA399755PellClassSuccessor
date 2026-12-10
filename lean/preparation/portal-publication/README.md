# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wu’s OEIS A399755 conjecture on Pell classes and least square partners

## Original statement

    For each positive integer $k$, put $D=k^2+1$. An integral solution is a pair $(x,y)\in\mathbb{Z}^2$ satisfying
    $$x^2-Dy^2=D.$$
    Two integral solutions $(x,y)$ and $(r,s)$ belong to the same class if there are $u,v\in\mathbb{Z}$ with
    $$u^2-Dv^2=1,\qquad x=ru+Dsv,\qquad y=rv+su.$$
    Write $C(k)$ for the assertion that there exist two integral solutions belonging to different classes. This is membership of $k$ in OEIS A399755 under the convention of one fundamental representative per class.
    
    A square partner of $k$ is a natural number $m>k$ for which $(k^2+1)(m^2+1)$ is a perfect square. Write $P(k,m)$ for this condition. Prove the full conjecture, including existence and the minimum property of the companion sequence A399491:
    $$\forall k\in\mathbb{N},\ k>0\ \Longrightarrow\ \exists m\in\mathbb{N},$$
    $$P(k,m)\ \land\ \bigl(\forall n\in\mathbb{N},\ P(k,n)\Rightarrow m\le n\bigr)\ \land\ \bigl(m<4k^3+3k\iff C(k)\bigr).$$
    Thus the same least square partner $m=A399491(k)$ satisfies the strict cubic inequality exactly when the generalized Pell equation has more than one fundamental solution class.

## Source or original work

    Chai Wah Wu, OEIS A399755, COMMENTS (explicit conjecture) and AUTHOR (September 10, 2026). Companion sequence A399491 defines the least square partner. The integral solution-class convention is described by John P. Robertson (2004), pp. 12–14.

## Definitions and assumptions

    Take $k\in\mathbb{N}$ with $k>0$. The partner indices and the square witness range over $\mathbb{N}$, and a natural number $t$ is a perfect square if $t=w^2$ for some $w\in\mathbb{N}$. All solution coordinates and all norm-one unit coordinates range over $\mathbb{Z}$. The class relation includes the unit $(u,v)=(-1,0)$ and therefore simultaneous negation. The parameter $D=k^2+1$ may have square factors.
