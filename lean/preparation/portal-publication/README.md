# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Higher-degree superintegrable Tannery metrics on the sphere

## Original statement

    Classify the Tannery metrics on the two-sphere whose geodesic flow admits a third globally smooth first integral, polynomial in the momenta of degree $m\ge 4$ and functionally independent of the geodesic Hamiltonian $H$ and the linear angular momentum $L$. Determine which profiles $h$ have this property. Give the classification both for the question as worded and with the additional requirement that the integral be irreducible. Problem 49 mentions the degree explicitly and the discussion immediately following it highlights irreducible examples. Give a necessary and sufficient criterion valid for every allowed profile and every such degree.
    
    The formal goal tests a criterion obtained by integrating the polar equations in each positive angular Fourier mode. Put $A(r)=1+h(\cos r)$, $u=p_r/A(r)$ and $v=p_\theta$. The mode of degree $m$ has the form
    $$\operatorname{Re}\!\left(e^{ik\theta}\sum_{j=0}^m a_j(r)u^{m-j}v^j\right),\qquad k\in\mathbb Z_{>0}.$$
    Prescribe $a_j(\pi/2)=c_j$ for a nonzero vector $c\in\mathbb C^{m+1}$ and set $a_{-1}=a_{-2}=0$. For $0\le j\le m$, compute the coefficients successively from
    $$a_j'(r)=-\frac{ik A(r)}{\sin^2 r}a_{j-1}(r)-\frac{(m+2-j)\cos r}{\sin^3 r}a_{j-2}(r).$$
    Test the resulting functions for
    $$\frac{ik A(r)}{\sin^2 r}a_m(r)+\frac{\cos r}{\sin^3 r}a_{m-1}(r)=0\qquad (0<r<\pi).$$
    In each stereographic cotangent chart also test that every derivative of the resulting real integral is locally bounded as the base point approaches the pole, for momenta near each fixed chart momentum. For the irreducible case also require the real mode itself to be irreducible. Each classification asks whether this test succeeds for some $k$ and $c$ at each degree, and hence which $h$ pass at some degree $m\ge 4$.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. Preprint version dated November 28, 2026. Section Eight, subsection Two, page Fifty-three, Problem Forty-nine and equations Fifty-five and Fifty-six.

## Definitions and assumptions

    Use the normalized rotationally symmetric Zoll family on $S^2$. In polar coordinates, $0\le r\le\pi$ and $\theta\in\mathbb R/2\pi\mathbb Z$, the metric is
    $$g_h=\bigl(1+h(\cos r)\bigr)^2\,dr^2+\sin^2 r\,d\theta^2.$$
    Here $h:[-1,1]\to\mathbb R$ is smooth up to the endpoints, $h(-x)=-h(x)$ for every $x\in[-1,1]$, $h(-1)=h(1)=0$, and $1+h(\cos r)>0$ for every $r\in[0,\pi]$.
    In canonical polar momenta,
    $$H=\tfrac12\left(\frac{p_r^2}{(1+h(\cos r))^2}+\frac{p_\theta^2}{\sin^2 r}\right),\qquad L=p_\theta.$$
    The first integral is required on the entire cotangent bundle, including both poles. Functional independence means that $dH,dL,dF$ are linearly independent on a dense open set. The formal target uses homogeneous degree $m$ in the momenta.
    
    Call a homogeneous first integral $F$ of degree $m$ irreducible if it is outside the real linear span of products $P Q$ of globally smooth homogeneous polynomial first integrals of positive degrees $d$ and $m-d$, with $0<d<m$. Factors need not be independent. Thus multiplying a lower-degree integral by a power of $L$ cannot qualify in this case. The formal parameter $\mathrm{strict}$ takes both values. The value true imposes irreducibility on both sides of the criterion.

## Source attribution

Authors: Alexey V. Bolsinov, Andrey Yu. Konyaev, Vladimir S. Matveev

Location: Section Eight, subsection Two, page Fifty-three, Problem Forty-nine and equations Fifty-five and Fifty-six.

Besse described the normalized Tannery family. Matveev and Shevchishin gave the reduction using the linear integral. Valent constructed local high-degree examples and global odd-degree examples. The source credits Dullin and coauthors with completing the cubic case.

Previous manuscript commit: `280d3caa2e59299fe8ad4737f957e1423f67d775`

## 中文题面

分类二球面上的 Tannery 度量，确定哪些剖面 $h$ 的测地流存在第三个全局光滑的第一积分。该积分对动量是次数为 $m\ge 4$ 的多项式，并与测地哈密顿量 $H$ 和线性角动量 $L$ 函数独立。原文第四十九题明确指定了次数，紧接着的讨论还强调了不可约的例子。请分别按原问的字面条件和另加不可约要求的条件分类。给出适用于全部允许剖面与每个所涉次数的充要判据。

形式化目标检验一个由逐个正角向傅里叶模积分极坐标方程得到的判据。记 $A(r)=1+h(\cos r)$、$u=p_r/A(r)$、$v=p_\theta$。次数为 $m$ 的单一角向模形如
$$\operatorname{Re}\!\left(e^{ik\theta}\sum_{j=0}^m a_j(r)u^{m-j}v^j\right),\qquad k\in\mathbb Z_{>0}.$$
取非零向量 $c\in\mathbb C^{m+1}$，设 $a_j(\pi/2)=c_j$，并令 $a_{-1}=a_{-2}=0$。对 $0\le j\le m$，按次序积分下式求各系数
$$a_j'(r)=-\frac{ik A(r)}{\sin^2 r}a_{j-1}(r)-\frac{(m+2-j)\cos r}{\sin^3 r}a_{j-2}(r).$$
检验所得函数是否满足
$$\frac{ik A(r)}{\sin^2 r}a_m(r)+\frac{\cos r}{\sin^3 r}a_{m-1}(r)=0\qquad (0<r<\pi).$$
在两个球极的球极投影余切坐标中，还需检验底点靠近极点、动量取在任一固定坐标动量附近时，所得实函数的各阶导数是否都局部有界。在不可约情形中还须检验所得的实模本身不可约。两种分类都要确定每个次数是否存在通过检验的 $k$ 和 $c$，从而确定哪些 $h$ 在某个 $m\ge 4$ 时通过检验。

## 中文假设

采用 $S^2$ 上旋转对称 Zoll 度量的标准归一化。极坐标满足 $0\le r\le\pi$、$\theta\in\mathbb R/2\pi\mathbb Z$，度量为
$$g_h=\bigl(1+h(\cos r)\bigr)^2\,dr^2+\sin^2 r\,d\theta^2.$$
其中 $h:[-1,1]\to\mathbb R$ 光滑至端点，对所有 $x\in[-1,1]$ 有 $h(-x)=-h(x)$，且 $h(-1)=h(1)=0$，对所有 $r\in[0,\pi]$ 有 $1+h(\cos r)>0$。
在正则极坐标对应的正则动量中，
$$H=\tfrac12\left(\frac{p_r^2}{(1+h(\cos r))^2}+\frac{p_\theta^2}{\sin^2 r}\right),\qquad L=p_\theta.$$
第一积分必须定义在含两极纤维的整个余切丛上。函数独立指 $dH,dL,dF$ 在稠密开集上线性独立。形式化目标取动量的齐次次数 $m$。

若次数为 $m$ 的齐次第一积分 $F$ 不属于所有乘积 $P Q$ 的实线性张成空间，则称它不可约。这里 $P,Q$ 为全局光滑的齐次多项式第一积分，正次数分别是 $d$ 和 $m-d$，其中 $0<d<m$。两个因子无需满足独立性。低次积分乘以 $L$ 的幂所得的升次积分因此无法满足不可约要求。形式化参数 $\mathrm{strict}$ 遍历两个布尔值。取真时，判据两侧都要求不可约。

## Mathematical value

This classification distinguishes independent higher-degree integrals from those generated by products of lower-degree integrals, with smoothness at both poles.

## 中文价值说明

该分类在保证两极光滑的前提下，区分独立的高次积分和由低次积分乘积生成的积分。
