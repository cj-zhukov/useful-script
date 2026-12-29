# Scripts

A collection of small, self-contained utility scripts that automate common
development tasks.

| Script | What it does |
|---|---|
| [`clean-rust-projects.sh`](#clean-rust-projectssh) | Runs `cargo clean` in every Rust project under a folder |
| [`clean-gone-branches.sh`](#clean-gone-branchessh) | Lists or deletes local git branches whose remote branch is gone |

## Usage

Run a script directly. Every script supports `--help`.

```bash
./<script-name>.sh [args]
./<script-name>.sh --help
```

---

## clean-rust-projects.sh

Runs `cargo clean` for every Rust project (detected by `Cargo.toml`) under a
directory. This frees disk space by removing large `target/` directories.

```bash
./clean-rust-projects.sh [ROOT_DIR]
```

| Argument | Required | Default | Description |
|---|---|---|---|
| `ROOT_DIR` | no | `~/code/rust` | Directory to scan |

Example:

```bash
./clean-rust-projects.sh ~/code/rust
```

---

## clean-gone-branches.sh

Lists local git branches whose remote branch no longer exists, typically
because the pull request was merged or closed. Nothing is deleted unless
`--delete` is passed. Deletion is forced (`git branch -D`).

```bash
./clean-gone-branches.sh [--delete] [REPO_DIR]
```

| Argument | Required | Default | Description |
|---|---|---|---|
| `--delete` | no | off | Delete the listed branches instead of only listing them |
| `REPO_DIR` | no | current directory | Git repository to check |

Example:

```bash
./clean-gone-branches.sh ~/code/my-project
./clean-gone-branches.sh --delete ~/code/my-project
```
