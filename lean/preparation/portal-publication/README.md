# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Higher-degree superintegrable Tannery metrics on the sphere

## Original statement

    Classify the Tannery metrics on the two-sphere whose geodesic flow admits a third globally smooth first integral, polynomial in the momenta of degree $m\ge 4$ and functionally independent of the geodesic Hamiltonian $H$ and the linear angular momentum $L$. Determine which profiles $h$ have this property. Give a necessary and sufficient criterion valid for every allowed profile and every such degree.
    
    The formal goal tests a criterion obtained by integrating the polar equations in each positive angular Fourier mode. Put $A(r)=1+h(\cos r)$, $u=p_r/A(r)$ and $v=p_\theta$. The mode of degree $m$ has the form
    $$\operatorname{Re}\!\left(e^{ik\theta}\sum_{j=0}^m a_j(r)u^{m-j}v^j\right),\qquad k\in\mathbb Z_{>0}.$$
    Prescribe $a_j(\pi/2)=c_j$ for a nonzero vector $c\in\mathbb C^{m+1}$ and set $a_{-1}=a_{-2}=0$. For $0\le j\le m$, compute the coefficients successively from
    $$a_j'(r)=-\frac{ik A(r)}{\sin^2 r}a_{j-1}(r)-\frac{(m+2-j)\cos r}{\sin^3 r}a_{j-2}(r).$$
    Test the resulting functions for
    $$\frac{ik A(r)}{\sin^2 r}a_m(r)+\frac{\cos r}{\sin^3 r}a_{m-1}(r)=0\qquad (0<r<\pi).$$
    In each stereographic cotangent chart also test that every derivative of the resulting real integral is locally bounded as the base point approaches the pole, for momenta near each fixed chart momentum. The classification asks whether this test succeeds for some $k$ and $c$ at each degree, and hence which $h$ pass at some degree $m\ge 4$.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. Preprint version dated November 28, 2026. Section Eight, subsection Two, page Fifty-three, Problem Forty-nine and equations Fifty-five and Fifty-six.

## Definitions and assumptions

    Use the normalized rotationally symmetric Zoll family on $S^2$. In polar coordinates, $0\le r\le\pi$ and $\theta\in\mathbb R/2\pi\mathbb Z$, the metric is
    $$g_h=\bigl(1+h(\cos r)\bigr)^2\,dr^2+\sin^2 r\,d\theta^2.$$
    Here $h:[-1,1]\to\mathbb R$ is smooth up to the endpoints, $h(-x)=-h(x)$ for every $x\in[-1,1]$, $h(-1)=h(1)=0$, and $1+h(\cos r)>0$ for every $r\in[0,\pi]$.
    In canonical polar momenta,
    $$H=\tfrac12\left(\frac{p_r^2}{(1+h(\cos r))^2}+\frac{p_\theta^2}{\sin^2 r}\right),\qquad L=p_\theta.$$
    The first integral is required on the entire cotangent bundle, including both poles. Functional independence means that $dH,dL,dF$ are linearly independent on a dense open set. The formal target uses homogeneous degree $m$ in the momenta.
