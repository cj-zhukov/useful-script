# Scripts

A collection of personal utility scripts.
Each script is self-contained and documented below.

The goal of this repository is to keep simple, reusable helpers
that automate common development tasks.

---

## Usage

Make a script executable:

```bash
chmod +x <script-name>.sh
```

Run it directly:
```bash
./<script-name>.sh [args]
```

# Example script

# clean-rust-projects.sh

## Description

Recursively scans subdirectories under a given root directory and runs
cargo clean for every Rust project (detected by the presence of Cargo.toml).
This helps free disk space by removing large target/ directories.

## Usage
```bash
./clean-rust-projects.sh [ROOT_DIR]
```

## Arguments

- ROOT_DIR (optional)
Directory to scan.
Defaults to ~/code/rust.

## Example
```bash
./clean-rust-projects.sh ~/code/rust
```

# clean-gone-branches.sh

## Description

Lists local git branches whose remote branch no longer exists (typically
because the pull request was merged or closed) and optionally deletes them.
Nothing is deleted unless --delete is passed. Deletion is forced (git branch -D).

## Usage
```bash
./clean-gone-branches.sh [--delete] [REPO_DIR]
```

## Arguments

- --delete (optional)
Delete the listed branches. Without it, the script only lists them.

- REPO_DIR (optional)
Git repository to check.
Defaults to the current directory.

## Example
```bash
./clean-gone-branches.sh ~/code/my-project
./clean-gone-branches.sh --delete ~/code/my-project
```
