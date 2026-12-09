# [NAME] Patterns & Anti-Patterns

This document defines the patterns and anti-patterns used by [SHORT_NAME].

## Patterns

- **Name**: [PATTERN_NAME]
- **Description**: [PATTERN_DESCRIPTION]
- **When**: [WHEN]
- **Example**:
```
    [EXAMPLE]
```

---

- **Name**: Cleared Bundled File: scripts/
- **Description**: Every skill keeps `scripts/locate-learnings.sh`, the storage probe fallback, cleared by the PEV-M standard itself: shell logic settles a writable memory bank folder deterministically on hosts where the prose steps in `references/learnings.md` cannot, and skill-creator's copy is the one every skill's copy matches.
- **When**: Storage step 6 in `references/learnings.md` calls for the fallback.
- **Example**:
```
    SKILL_DIR="<absolute path of the folder holding this SKILL.md>"; SH="$(for c in sh bash dash; do "$c" -c ':' 2>/dev/null && { echo "$c"; break; }; done)"; "$SH" "$SKILL_DIR/scripts/locate-learnings.sh" [SHORT_NAME]
```

---

## Anti-Patterns

- **Name**: [ANTI_PATTERN_NAME]
- **Description**: [ANTI_PATTERN_DESCRIPTION]
- **Why**: [WHY]
- **Instead**: [INSTEAD]

---