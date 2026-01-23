---
name: uv-upgrade-workflow
description: Step-by-step workflow for safely upgrading Python dependencies using `uv`.
---

# Workflow: `uv-upgrade-workflow`

This skill guides you through the process of safely upgrading Python dependencies using `uv`. Follow these steps exactly to ensure project stability.

## Prerequisites

Before starting, ensure:

- [ ] `uv` is installed and available in the PATH.
- [ ] A `pyproject.toml` and `uv.lock` file exist in the project root.
- [ ] A test suite (e.g., `pytest`) is configured and passing in the current state.

## Steps

### 1. Preparation & Baseline

1.  **Update uv**: (Optional but recommended)
    - Run `uv self update` to ensure you are using the latest version of `uv`.
2.  **Health Check**:
    - Run `uv lock --check` to ensure the lockfile is consistent with `pyproject.toml`.
    - Run the test suite (e.g., `pytest`) to confirm tests pass before any changes.
    - _Verification_: If `uv lock --check` fails, run `uv lock` first. If tests fail, do not proceed until the baseline is fixed.
3.  **Back up Lockfile**:
    - `cp uv.lock uv.lock.bak`
    - _Verification_: Check that `uv.lock.bak` exists.

### 2. Execution

Choose one of the following upgrade paths:

- **Option A: Full Upgrade** (All dependencies):
  - Run `uv lock --upgrade`
- **Option B: Targeted Upgrade** (Specific package):
  - Run `uv lock --upgrade-package <package_name>`

After upgrading the lockfile, apply the changes to your local environment:

- Run `uv sync`
- _Verification_: Check that `uv.lock` has been modified.

### 3. Validation & Inspection

1.  **Consistency Check**:
    - Run `uv lock --check` to verify the new lockfile is valid.
2.  **Inspect Changes**:
    - Run `uv tree --depth 1` to see the top-level dependency versions.
    - Compare with the previous state if needed.
3.  **Run Tests**:
    - Run the test suite again.
    - _Verification_: Ensure all tests pass with the upgraded dependencies.

### 4. Finalization

1.  **Cleanup**:
    - If tests pass, remove the backup: `rm uv.lock.bak`.
    - _Verification_: `uv.lock.bak` is removed.
2.  **Commit Changes**:
    - Commit `uv.lock` (and `pyproject.toml` if modified).

## Rollback / Failure Handling

If any step fails, especially the validation step:

1.  **Restore Lockfile**:
    - `mv uv.lock.bak uv.lock`
2.  **Sync Environment**:
    - Run `uv sync` to restore the environment to the original state.
3.  **Report Failure**:
    - Provide the test failure logs to the user.
    - List the packages that were attempted to be upgraded.
