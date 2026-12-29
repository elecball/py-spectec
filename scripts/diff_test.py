import json
from pathlib import Path
import platform
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from parser.export import export

version = Path(".python-version").read_text().strip()
runtime = f"{platform.python_implementation()} {platform.python_version()}"
if runtime != f"CPython {version}":
    sys.exit(f"Expected CPython {version}, found {runtime}. Run uv venv or set PYTHON.")
print(runtime, flush=True)


def cases():
    for file in sorted(Path("tests").glob("*.py")):
        for line, text in enumerate(file.read_text().splitlines(), 1):
            source = text.strip()
            if source and not source.startswith("#"):
                yield f"{file}:{line}", source


path = Path("_build/input.json")
total = failed = 0
for location, source in cases():
    try:
        path.write_text(json.dumps(export(source)))
    except (SyntaxError, ValueError) as exc:
        sys.exit(f"{location}: {exc}")
    expected = str(eval(source, {"__builtins__": {}}))
    run = subprocess.run(["spectec", "python", "eval", "--det", "-p", str(path)],
                         text=True, stdout=subprocess.PIPE)
    actual = run.stdout.strip() if run.returncode == 0 else "<error>"
    print(f"{location}  {source}  CPython={expected}  SpecTec={actual}")
    total += 1
    failed += expected != actual

if not total:
    sys.exit("No active tests")
print(f"{total - failed} passed, {failed} failed")
sys.exit(int(failed > 0))
