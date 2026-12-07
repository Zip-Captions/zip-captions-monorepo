# Review Contract

**Purpose**: The rules for every review in this project: the human's, Claude Code's
self-review and any automated reviewer's. This is the hand-applied form of the AI-DLC
reviewer contract. The engine's verdict tokens, receipts, iteration caps and repair loop
are not used.

## Rules

1. **Refute, do not confirm.** Assume a defect exists and look for it. A clean review is
   what remains after the search fails.
2. **Ground findings in evidence.** Say what you checked and what you saw. A finding
   backed only by opinion is a suggestion and does not block. If a claim depends on a
   check you cannot run, name the check instead of guessing the result.
3. **Separate correctness from readiness.** A defect in the change is a correctness
   finding. A missing device pass or approval is a readiness gap. Judge the verdict from
   open findings only; a settled or dismissed finding does not block.

## Gate weight

A clean review from an automated reviewer (CodeRabbit or the OpenHands assistant) is not
evidence toward any gate. It does not replace a test run, a device check or a human
approval.

`.agents/skills/custom-codereview-guide.md` carries its own wording of the three rules,
because it is injected into the OpenHands review prompt as written. When the rules change
here, update the guide in the same change.
