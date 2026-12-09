# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Perfect factors do not imply a perfect composite: the $\mathbb F_3$ counterexample

## Original statement

    Over the alphabet $X=\mathbb F_3=\mathbb Z/3$, let $F(a,b)=(a+b,\,a-b)$ and take $A=B=C=F$, with the composite $U=C^{(23)}B^{(13)}A^{(12)}$, graphs and index-one orthogonal arrays as in c1. Then the graph of $F$ is an index-one $\mathrm{OA}(9,4,3,2)$ (so $F$ is perfect), but the graph of $U$ is not an index-one strength-three array: explicitly $U(x,y,z)=(x+y+z,\,2x-z,\,-2y+z)$, and the projection onto the columns $(x,z,q)$ is not injective.

## Source or original work

    Mathesis: pozsgay-wanless-nonlinear-classical-factors, version 2.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23903312-resolving-pozsgay-wanless-s-factor-perfection-question-and-qubit/blob/567d959bfad15c3aec33d8c714353600ddd1ca7b/versions/v2/manuscript/note.tex
    Statement location: quote_1: bytes 17114..17187 sha256 3f138ca0fdda1484c09bb49fb44732cddb08f45cdc5c287442c3620607ddea4e; quote_2: bytes 17488..17568 sha256 c65bceffb9faa285c94849a68cd96a4532cee936ca51c2381fa5acc905e092e1
    Mathesis target: mathesis-papers/10.5281-zenodo.23903312-resolving-pozsgay-wanless-s-factor-perfection-question-and-qubit/direct-81c4424598b3b8990326dd36
    Source SHA-256: 87b3a5c5a0e7d79b6908142ed0c2ac80efe871a6d39d8f33fc6f0783e40c424d
    Target SHA-256: c4cf0745b0c1edcbb76cbcb1e4e5d9943069681c2b614ff557b303a159f5c9da
    Public package SHA-256: 6359524f5f93d77e96cc7dfa64fe477af35862b11efc2229283d57784aaa3e85

## Definitions and assumptions

    definitions: $F:\mathbb F_3^2\to\mathbb F_3^2$, $F(a,b)=(a+b,a-b)$. Composite $U=C^{(23)}B^{(13)}A^{(12)}$ with $A=B=C=F$, and graphs and index-one OA as in c1.
    
    domains: Alphabet $X=\mathbb F_3=\mathbb Z/3$.
    
    quantifiers: A closed statement about the specific gate $F$.
    
    assumptions: None.
    
    boundaries: A single explicit instance.
    
    nonvacuity: A concrete closed statement, so it cannot hold vacuously.
    
    prerequisites: Direct computation: $U(x,y,z)=(x+y+z,2x-z,-2y+z)$.
