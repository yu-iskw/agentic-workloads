# Troubleshooting Changie

This document provides solutions for common issues encountered when using `changie` in this repository.

## 1. "kind not found but configuration expects one"

This error usually occurs when the `kind` field in a fragment does not match any `key` or `label` defined in `.changie.yaml`.

**Solution**:

1. Run the standardization script:
   ```bash
   .cursor/skills/manage-changelog/scripts/standardize-fragments.sh
   ```
2. Verify your `.changie.yaml` has both `label` and `key` for each kind:
   ```yaml
   kinds:
     - label: Features
       key: feat
   ```

## 2. "open .changes/.changes/header.md: no such file or directory"

This happens when `headerPath` in `.changie.yaml` is incorrectly set with a double `.changes/` prefix. Changie automatically prepends the `changesDir` to the `headerPath`.

**Solution**:
Update `.changie.yaml` to use a path relative to the `changesDir`:

```yaml
# Correct
headerPath: header.md

# Incorrect (will result in .changes/.changes/header.md)
headerPath: .changes/header.md
```

## 3. Empty or Missing Sections in Batching

If `changie batch auto` produces a version file with missing sections, it's likely because the fragments were not parsed correctly due to `kind` mismatches.

**Solution**:

- Standardize fragments (see Issue #1).
- Use `--dry-run` to verify before committing:
  ```bash
  changie batch auto --dry-run
  ```

## 4. First-time Batching Failures

If you have no git tags, `changie next auto` or `changie batch auto` might fail or behave unexpectedly if it can't determine a starting point.

**Solution**:

- Manually specify the first version:
  ```bash
  changie batch v0.1.0
  ```
- Ensure you have a `header.md` in `.changes/`.
