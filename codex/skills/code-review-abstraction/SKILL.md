---
name: code-review-abstraction
description: Review code changes for duplicated concepts, unnecessary abstractions, misplaced responsibilities, and missed reuse of existing abstractions.
---

# Abstraction Review

Before judging the change, search the repository for analogous implementations and existing abstractions.

Look for:

- parallel abstractions representing the same concept;
- duplicated logic that should evolve together;
- unnecessary wrappers, helpers, interfaces, or layers;
- responsibilities placed at the wrong abstraction level;
- duplicated state or competing representations of the same information;
- special cases that should naturally fit an existing abstraction;
- abstractions generalized beyond actual requirements.

Prefer fewer concepts over fewer lines.

Prefer extending an existing abstraction when the new behavior belongs to the same responsibility.

Do not recommend abstraction merely because code looks similar.
Do not introduce speculative abstractions for hypothetical future reuse.

Only report issues with a concrete maintenance or architectural consequence.
