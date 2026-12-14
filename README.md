# Higher-degree superintegrable Tannery metrics on the sphere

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

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

# Lean4Human Proof Workspace

**English** · [简体中文](#简体中文)

Use this template to host one mathematical proposition `P`. The target registry starts empty. A maintainer registers the source, its exact location and the Lean statement. Contributors can then submit a proof of either `P` or `¬ P`. To see which versions of the Books template and the Mathesis layer are installed, run `./tbook template status` from the repository root.

Each Lean4Human topic repository holds one frozen proposition node in Lean4Human’s kernel-verified mathematical knowledge graph. Its permanent problem ID leads back to the exact source and location. Whole-paper inventories map relationships across statements, including reuse of existing results and derivation from other statements in the paper. An open node is settled when an offline Lean kernel run issues a receipt verifying a proof of the frozen proposition or its negation.

Browse the Lean4Human problem catalog. [English catalog](https://lean4human.org/en/problems) · [简体中文题库](https://lean4human.org/zh/problems)

## Set up a workspace

The template already contains the proof workflows and pinned Lean environment. If you used **Use this template** to create a repository, bind the empty registry and both tool configuration files to its repository name before registering a target. Then check the installed layout from the repository root. [Instance setup](PROJECT.md#merge-rules-for-proof-prs) · [How to register a proposition](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

The layout check reads `lean/targets.json`. With an empty registry, it reports `workspace-installed` and `research_ready: false`. Proof submissions open once the maintainer registers the target and marks it ready. The proposition is undecided while there is no verified solution, including after a failed build. A verified proof of the proposition gives `proved`. A verified proof of its negation gives `disproved`.

A proof can opt into the official trureturing library. The proof workflow resolves the version requested in the solution. [Choose an upstream version](lean/PROOF_SUBMISSION.md#use-a-theorem-from-trureturing)

## Try the examples

- Copy the Mathesis LaTeX manuscript to your writing directory and supply your authors, statement and references. [Sample manuscript](docs/layer-mathesis/manuscript/note.tex)
- With Lean installed, run `lake exe cache get && lake build Solution` inside `lean/demo/` to compile a proof of the binomial square identity for all integers. The demo is a standalone practice exercise. [Demo statement](lean/demo/Target.lean) · [Worked proof](lean/demo/Solution.lean)

## Submit a proof

1. Find the ready target ID and source location in `lean/targets.json`. Read the exact proposition in `lean/targets/<id>/Target.lean`.
2. To prepare a local editor workspace, run `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` from the repository root, using the registered ID.
3. Import `Target` in `lean/proofs/<id>/Solution.lean`. To prove the proposition, declare `wishpool_solution : wishpool_target_prop`. To disprove it, declare `wishpool_disproof : ¬ wishpool_target_prop`. If you have a counterexample, use it to derive the negation in Lean. Place any helper modules under `lean/proofs/<id>/Modules/`.
4. Enable Actions in your fork and push the branch containing your solution and helpers. In your fork’s Actions tab, open the **Paper target contribution** run for the commit you pushed and check the **Fork proof precheck** job. Once it passes for your latest commit, open a pull request against `main`. If you opened one early, close it and open a new PR from the same branch. You can also reopen the original PR to keep its discussion. Read **Mathesis paper proof** on the current PR commit. Open the linked run to see the original proof receipt. In a Lean4Human topic, the portal records whether Lean verified the proposition or its negation.

For a worked submission and the repository's branch and PR conventions, see the [proof submission guide](lean/PROOF_SUBMISSION.md) and [contributing guide](PROJECT.md#contributing). Contributors confirm CC BY 4.0 for original proof contributions in the PR body. [Content contribution terms](PROJECT.md#content-contribution-terms)

In a Lean4Human topic repository, the first verified proof or disproof merged into protected `main` settles the proposition. Lean4Human permanently records the author's GitHub identity in its ledger using the account's immutable numeric ID, and the author becomes the topic maintainer. After that merge, only the first author or users with write, maintain, or admin access to the topic repository may submit CI-verified updates. Lean4Human automatically closes PRs targeting `main` from other authors. [Attribution and merge rules](https://github.com/the-omega-institute/lean4human/issues/133)

Read how Lean4Human verifies proofs and assigns credit. Explore whole-paper inventories and their links to propositions. The Honors Hall recognizes first verified solutions on Lean4Human and contributions to paper mapping. [Story](https://lean4human.org/en/story) · [Charted Papers & Works](https://lean4human.org/en/papers) · [Honors Hall](https://lean4human.org/en/leaderboard)

Link the GitHub account you use to submit proofs to see your first accepted solutions and later verified PRs under **My verified solutions**. [Account Honors & Verified Solutions](https://lean4human.org/en/account)

To correct credit for a proof or disproof, select **Report an attribution error on GitHub (public)** on its problem page.

In the A008365 example, the maintainer registered Detlefs's conjecture and a contributor used 17 as a counterexample. The solution-only PR received a `disproved` receipt. GitHub blocked a separate PR that also changed the target. [Registered proposition](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [Verified disproof](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [Rejected target change](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)

## 简体中文

[English](#lean4human-proof-workspace) · **简体中文**

这个模板为每个下游项目接收一个命题 `P`。模板自带空的目标登记表。创建项目后，维护者提交命题原文、出处和 Lean 陈述，贡献者可以用 Lean 证明 `P` 或 `¬ P`。克隆后，在仓库根目录用 `./tbook template status` 查看书库和 Mathesis 两层的安装状态。

每个 Lean4Human 题仓保存一个已冻结的命题，是 Lean4Human 内核验证数学知识图谱中的一个节点。通过永久题号可回查命题的确切来源及原文定位。整篇论文的清单记录命题之间的关系，包括对已有结果的复用和从同篇其他条目得到的推导。离线 Lean 内核运行生成回执，核实冻结命题的证明或否证，开放节点由此定真。

可在 Lean4Human 题库浏览命题。[简体中文题库](https://lean4human.org/zh/problems) · [English catalog](https://lean4human.org/en/problems)

### 初始化与本地检查

模板已包含证明工作流和固定版本的 Lean 环境。手动从模板建仓后，先将空的命题登记表和两份工具配置绑定到新仓，再从仓库根目录检查布局。[实例初始化](PROJECT.md#命题-pr-的合并规则) · [命题准备指南](lean/PROPOSITION.md)

```sh
bash docs/layer-mathesis/mathesis check --layout-only
```

布局检查读取 `lean/targets.json`。登记表为空时，安装报告为 `workspace-installed`、`research_ready: false`。维护者登记并开放唯一命题后才接受证明。登记后，解答可以暂空，结论为待定。Lean 验证原命题后记为成立（`proved`），验证同一命题的否定后记为不成立（`disproved`）。编译失败时仍为待定。

解答可以按需启用 trureturing 官方库。证明工作流在验证本次提交时解析解答指定的版本。[选择上游版本](lean/PROOF_SUBMISSION.md#使用-trureturing-定理)

### 本地样稿与 Lean demo

- `docs/layer-mathesis/manuscript/note.tex` 是 Mathesis 的 LaTeX 样稿。复制到自己的写作目录，填写实际作者、陈述和参考文献。
- `lean/demo/` 是初始化安装的独立 Lean 练习。已安装 Lean 的贡献者可以在该目录运行 `lake exe cache get && lake build Solution`，编译对任意整数成立的完全平方公式。这个练习的命题与解答只用于演示。[命题](lean/demo/Target.lean) · [解答](lean/demo/Solution.lean)

### 提交证明

1. 从 `lean/targets.json` 找到已开放的命题 ID 与原文定位，并阅读 `lean/targets/<id>/Target.lean`。
2. 可在仓库根目录运行 `bash docs/layer-mathesis/mathesis harness paper-prepare . <id>` 生成供编辑器使用的 Lake 工作区。将 `<id>` 换成登记表中的 ID。
3. 在 `lean/proofs/<id>/Solution.lean` 导入 `Target`，选择一个方向。证明原命题时声明 `wishpool_solution : wishpool_target_prop`，否证时声明 `wishpool_disproof : ¬ wishpool_target_prop`。给出反例时，用它推出原命题的否定。需要辅助模块时放在 `lean/proofs/<id>/Modules/`。
4. 在自己的 fork 启用 Actions，推送只包含解答及辅助模块的分支。在 fork 的 Actions 页面打开本次提交的 **Paper target contribution** 运行，确认最新提交的 **Fork proof precheck** 通过后，向题仓的 `main` 发起 PR。如果已经提前开了 PR，关闭后从同一分支新开一个即可。想保留讨论，也可以重新打开原 PR。查看当前提交的 **Mathesis paper proof** 检查结果。打开对应运行可查看原始回执。在 Lean4Human 题仓中，门户记录 Lean 验证的是原命题还是其否定。

具体示例见 [Mathesis 解答提交指南](lean/PROOF_SUBMISSION.md)。提交人在 PR 正文确认对原创证明贡献采用 CC BY 4.0。[内容共创协议](PROJECT.md#内容共创协议) · [贡献与协作规范](CONTRIBUTING.md)

在 Lean4Human 题仓中，首个通过验证并合入受保护 `main` 分支的证明或否证确定命题的结论。Lean4Human 用作者 GitHub 账号不可变的数字 ID 将其身份永久记入账本，作者成为题仓维护者。此后，只有首证作者或拥有该题仓 `write`、`maintain` 或 `admin` 权限的用户可以提交经 CI 验证的更新。Lean4Human 会自动关闭其他作者发往 `main` 的 PR。[署名与合并规则](https://github.com/the-omega-institute/lean4human/issues/133)

了解 Lean4Human 如何核验证明和记录署名，并查阅整篇论文的清单及其关联命题。荣耀殿堂表彰本站首解和文献测绘贡献。[故事](https://lean4human.org/zh/story) · [文献测绘成果](https://lean4human.org/zh/papers) · [荣耀殿堂](https://lean4human.org/zh/leaderboard)

绑定提交证明时使用的 GitHub 账户，即可在「我的已验证解答」中查看获接纳的首解和后续通过验证的 PR。[个人荣誉与已验证解答](https://lean4human.org/zh/account)

如需更正证明或否证的署名，请在对应题页选择「向 GitHub 公开反馈署名错误」。

A008365 示例先固定 Detlefs 猜想，再用 17 构造反例。只提交解答的 PR 得到了 `disproved` 回执；另一条 PR 同时改动了目标文件，GitHub 阻止了合并。[登记命题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/2) · [提交否证](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/4) · [拒绝改题](https://github.com/the-omega-institute/lean4human-prover-example-a008365/pull/5)
