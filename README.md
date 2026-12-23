# labmem

RAM, swap and VRAM tools for Linux workstations.

| Command | Purpose |
|---|---|
| `labmem` | Usage, top processes, live monitor and planner |
| `labmem-clean` | Drops kernel caches and clears swap immediately |

## Install or update

```bash
curl -fsSL https://raw.githubusercontent.com/mgaurlab/labmem/main/install.sh | bash
```

Requires Python 3.8+, `rich` and `curl`.

## Usage

```bash
labmem status -g
labmem monitor
labmem free 8G
labmem-clean --dry-run
labmem-clean --swap-only
```

## Caution

`labmem-clean` requires `sudo`. Preview with `--dry-run` first, and do not use
`--force` while important jobs are running.
