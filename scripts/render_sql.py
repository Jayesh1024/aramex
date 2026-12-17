"""Render the bq/ SQL templates for one environment.

Replaces ${NAME} placeholders in every file under the source directories with the
values from config/<env>.env and writes the result to an output directory. The
source files are never modified. Without --src, bq/gold and bq/silver are rendered.

    python scripts/render_sql.py prod --out build/prod
    python scripts/render_sql.py dev  --out build/dev
    python scripts/render_sql.py dev  --out build/dev --src bq/gold/views --src /path/to/other/sql

<<<<<<< HEAD
Output keeps the layout of each source directory: paths inside the repo keep their
repo-relative path (bq/gold/views/...), paths outside it go under <dirname>/....
=======
Only the files directly inside each source directory are rendered (no recursion), and
they are written straight into the output directory, without recreating the source path.
Fails if two source files would be written to the same output file.
>>>>>>> dev

Fails if a placeholder has no value in the env file.
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC_DIRS = ("bq/gold", "bq/silver")
PLACEHOLDER = re.compile(r"\$\{([A-Z][A-Z0-9_]*)\}")


def load_env(path: Path) -> dict[str, str]:
    values = {}
    for n, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        key, sep, val = line.partition("=")
        if not sep:
            sys.exit(f"{path}:{n}: expected KEY=VALUE")
        values[key.strip()] = val.strip()
    return values


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument("env", help="environment name, reads config/<env>.env")
    ap.add_argument("--out", required=True, help="output directory")
    ap.add_argument("--src", action="append", metavar="DIR",
                    help="directory containing the SQL files; repeatable (default: bq/gold and bq/silver)")
    args = ap.parse_args()

    env_file = ROOT / "config" / f"{args.env}.env"
    if not env_file.exists():
        sys.exit(f"Config not found: {env_file}")
    values = load_env(env_file)
    out = Path(args.out).resolve()
    src_dirs = [Path(d).resolve() for d in args.src] if args.src else [ROOT / d for d in SRC_DIRS]
    for d in src_dirs:
        if not d.is_dir():
            sys.exit(f"Source directory not found: {d}")

<<<<<<< HEAD
    def out_path(path: Path, src: Path) -> Path:
        base = ROOT if src.is_relative_to(ROOT) else src.parent
        return out / path.relative_to(base)

    missing: dict[str, set[str]] = {}
    rendered = 0
    for src in src_dirs:
        for path in sorted(src.rglob("*")):
=======
    written: dict[Path, Path] = {}
    missing: dict[str, set[str]] = {}
    rendered = 0
    for src in src_dirs:
        for path in sorted(src.glob("*")):
>>>>>>> dev
            if not path.is_file() or path.name == ".gitkeep":
                continue
            text = path.read_text(encoding="utf-8")
            for name in set(PLACEHOLDER.findall(text)) - values.keys():
                missing.setdefault(name, set()).add(str(path))
<<<<<<< HEAD
            target = out_path(path, src)
            target.parent.mkdir(parents=True, exist_ok=True)
=======
            target = out / path.name
            if target in written:
                sys.exit(f"{path} and {written[target]} would both be written to {target}")
            written[target] = path
            out.mkdir(parents=True, exist_ok=True)
>>>>>>> dev
            target.write_text(PLACEHOLDER.sub(lambda m: values.get(m.group(1), m.group(0)), text), encoding="utf-8")
            rendered += 1

    if missing:
        for name, files in sorted(missing.items()):
            print(f"[ERROR] ${{{name}}} not defined in {env_file.name} (e.g. {sorted(files)[0]})", file=sys.stderr)
        sys.exit(1)
    print(f"Rendered {rendered} files to {out}")


if __name__ == "__main__":
    main()
