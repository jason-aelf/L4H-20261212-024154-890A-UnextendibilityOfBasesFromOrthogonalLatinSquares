# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are the mutually unbiased bases from orthogonal Latin squares always unextendible?

## Original statement

    For every integer $d\ge 2$, every family of $\mu\ge 0$ mutually orthogonal Latin squares of order $d$, and every normalized complex Hadamard matrix $H$ of order $d$, take the $\mu+2$ pairwise mutually unbiased bases of $\mathbb{C}^{d}\otimes\mathbb{C}^{d}$ from the construction below. Is every such family unextendible, meaning that there is no further orthonormal basis mutually unbiased to each of its bases? A negative answer requires an instance of the construction together with a further basis.

## Source or original work

    Daniel McNulty and Stefan Weigert, Mutually Unbiased Bases in Composite Dimensions – A Review, arXiv version two, Problem Ten dot Nine on page seventy-eight.

## Definitions and assumptions

    Use $I=\{0,\ldots,d-1\}$ and the product coordinate basis on $I\times I$. A Latin square is a map $L:I\times I\to I$ whose rows and columns are permutations. Two such squares are orthogonal if $(x,y)\mapsto(L(x,y),L'(x,y))$ is a bijection of $I\times I$. Adjoin the two arrays $A(x,y)=x$ and $B(x,y)=y$ to the given squares.
    
    The rows of $H$ are orthonormal and $|H_{jk}|^2=1/d$ for every $j,k\in I$. Each augmented array $Q$ gives a basis whose vectors $v^Q_{s,j}$ are indexed by $s,j\in I$. Their coordinates are
    $$
    v^Q_{s,j}(x,y)=
    \begin{cases}
    H_{j,y} & \text{if } Q=A \text{ and } Q(x,y)=s,\\
    H_{j,x} & \text{if } Q(x,y)=s \text{ for any other array } Q,\\
    0 & \text{if } Q(x,y)\ne s.
    \end{cases}
    $$
    Two orthonormal bases of this tensor-square space are mutually unbiased if $|\langle u,v\rangle|^2=1/d^2$ for every vector $u$ in the first basis and every vector $v$ in the second.
