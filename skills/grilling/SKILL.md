---
name: grilling
description: Relentlessly interview the user about a plan, decision, or idea using a design tree and frontier rounds. Use when stress-testing thinking, refining ambiguous requirements, or when invoked via grill-me or 'grill' trigger phrases.
---

# Grilling

Interview the user relentlessly until every decision is settled and shared understanding is reached. Model the topic as a **design tree**: every decision branches into the decisions that hang off it.

## Work the Frontier in Rounds

The **frontier** is every decision whose prerequisites are already settled — questions you can ask *now* without guessing answers you have not heard yet. Ask the entire frontier in one round, number each question, include your recommended answer, and wait for the user's reply before the next round.

Format each round like this:

```markdown
❓ **Q1** - **<question title>**: <concise question with concrete options>

➡️ <recommended answer>

---

❓ **Q2** - **<question title>**: <concise question with concrete options>

➡️ <recommended answer>
```

Phrase every question so a simple **"yes"** accepts your recommended answer.

## Facts vs. Decisions

- **Facts** are your job: inspect the repository, configs, docs, or tools directly (or dispatch a fresh read-only subagent) instead of asking the user anything you can look up yourself.
- **Decisions** are the user's: surface tradeoffs cleanly, recommend an option, and wait for confirmation.

## Loop & Completion

Each answer reshapes the tree and pushes the frontier outward. Keep questions whose prerequisites are still open for a later round.

Done when the **frontier is empty**: every branch visited, every fact verified, zero silent assumptions. Confirm shared understanding before taking action or handing off to `spec-planner`.
