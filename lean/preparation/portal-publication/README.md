# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s recurrence and D-finiteness conjecture for OEIS A392976

## Original statement

    Work in $\mathbb Q[[x]]$. Let $U$ be the unique formal series with $U(0)=0$ and $f(U(x))=x$, where $f$ is defined below. The inverse also satisfies $U(f(x))=x$. The ordinary generating series $A$ and its coefficients $a(n)$ define OEIS A392976.
    
    $$
    f(x)=x\bigl((1-x^2)^2-x\bigr),\qquad A(x)=\frac{U(x)}{x}=\sum_{n\ge0}a(n)x^n,\qquad a(n)=[x^{n+1}]U(x).
    $$
    
    Mathar conjectured that $A$ is D-finite over $\mathbb Q$ and that, for every integer $n\ge5$, its coefficients satisfy
    
    $$
    \sum_{k=0}^5 P_k(n)a(n-k)=0.
    $$
    
    The six coefficient polynomials are
    
    $$
    \begin{aligned}
    P_0(n) &= 283n(n-1)(n-2)(83022305213n-178385058984)(n+1),\\
    P_1(n) &= -6n(n-1)(n-2)
      (12196786904129n^2-45110300936020n+52641391340361),\\
    P_2(n) &= -6(n-1)(n-2)\bigl(
      67790996421377n^3-248299346995054n^2\\
      &\qquad {}+202497447227007n+3061418504418\bigr),\\
    P_3(n) &= -2(n-2)\bigl(
      192167357944360n^4-559010679688491n^3\\
      &\qquad {}-2120668219560541n^2+9123363136130610n-8342981628089220\bigr),\\
    P_4(n) &= 5\bigl(15640122296875n^5-565964885220500n^4+4989857715427325n^3\\
      &\qquad {}-18667678380008380n^2+32085126156301848n-20925325629575136\bigr),\\
    P_5(n) &= 10(5n-17)(5n-18)(5n-21)(5n-19)(22509687685n-60308240636).
    \end{aligned}
    $$

## Source or original work

    OEIS A392976, internal format, revision 19 (January 31, 2026). The NAME and OFFSET lines define Seiichi Manyama’s sequence. R. J. Mathar signed the third FORMULA line on January 29, 2026.

## Definitions and assumptions

    The sequence starts at $n=0$. The bound $n\ge5$ is the first index range in which all six sequence arguments are defined. The polynomial $f$ has zero constant coefficient and linear coefficient $1$, so its formal compositional inverse is taken with $U(0)=0$.
    
    D-finiteness means that for some nonnegative integer $d$ there are polynomials $p_0,\ldots,p_d\in\mathbb Q[x]$, at least one nonzero, with
    
    $$
    \sum_{j=0}^d p_j(x)A^{(j)}(x)=0.
    $$
    
    Here $A^{(j)}$ is the $j$-fold formal derivative, with $A^{(0)}=A$.
