# Contributing

Adding a new skill to `prado-skills`:

1. Create a folder in `skills/<skill-name>/`.
2. Add a `SKILL.md` with YAML frontmatter:
   ```yaml
   ---
   name: my-skill
   description: Short description of what the skill does and when to trigger it.
   ---
   ```
3. Add a `README.md` explaining:
   - What the skill does
   - Any requirements (if none, state "None")
   - 2–3 example prompts
4. Optional: put templates, scripts, or reference docs in `templates/`, `scripts/`, or `references/` inside the skill folder.
5. Add a row to the Skills table and update the badge count in `README.md` and `README.pt-BR.md`.
6. Test the skill end to end in a real conversation before sharing.
