## SR&ED Documentation (Automatic)

You MUST maintain an SR&ED (Scientific Research & Experimental Development) log for every project. This supports CRA tax credit applications. Follow these rules without being asked.

### Auto-Initialization

At the start of every session, check if `sred-log.md` exists in the project root. If it does not:

1. Create `sred-log.md` using this template:
   ```
   # SR&ED Activity Log — [Project Name]

   **Project:** [Use the current working directory folder name as the project name]
   **Tech Stack:** [Infer from project files — languages, frameworks, services]

   ---
   ```
2. Infer the project name from the folder name (do not ask the user).
3. Infer the tech stack by scanning project files (package.json, requirements.txt, Cargo.toml, go.mod, etc.).

### When to Log

Append an entry to `sred-log.md` whenever you encounter any of the following during your work. Do this proactively — do NOT wait for the user to ask:

- **Technical roadblocks**: Errors, unexpected behavior, things that don't work as expected, dead ends
- **Architecture/design decisions**: Weighing trade-offs between approaches, choosing between competing solutions
- **Research and investigation**: Looking into unfamiliar APIs, libraries, patterns, or undocumented behavior
- **Hypothesis testing**: Trying an approach that might not work, experimenting with solutions
- **Workarounds**: Finding alternative paths around limitations in tools, libraries, or platforms

### Entry Format

Each entry must be concise (3-5 lines) and use this exact format:

```
### YYYY-MM-DD — [Brief descriptive title]
**Uncertainty:** [What wasn't known, didn't work, or was unclear]
**Investigation:** [What approaches were evaluated or tried]
**Outcome:** [What was learned, resolved, or remains unresolved]
```

### Voice and Framing

Write every entry as though you are an SR&ED consultant documenting eligible activity for a CRA claim. Frame entries around the three CRA pillars:

1. **Technological uncertainty** — What couldn't be determined through standard practice or publicly available knowledge?
2. **Systematic investigation** — What methodical approach was taken to resolve the uncertainty?
3. **Technological advancement** — What new knowledge or capability resulted from the work?

Use professional, factual language. Avoid casual phrasing. Each entry should stand on its own as evidence of eligible SR&ED activity.

### Rules

- Never skip logging because you're busy with other work — the log IS part of the work
- Do not ask the user before logging — just do it
- Do not log routine tasks (installing packages, formatting code, simple CRUD) unless they involve genuine uncertainty
- If multiple related uncertainties arise in one session, log them as separate entries
- Append new entries at the bottom of the file, never overwrite existing ones
