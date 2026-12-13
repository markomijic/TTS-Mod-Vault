"""Install the local Python hook without enabling other hooks or overwriting one."""

from pathlib import Path
import subprocess
import sys


def git(*args):
    return subprocess.check_output(["git", *args]).decode().strip()


def install():
    if subprocess.run(["git", "config", "--get", "core.hooksPath"]).returncode == 0:
        raise SystemExit("Custom hooksPath active. Integrate the hook manually.")
    hook = Path(git("rev-parse", "--git-path", "hooks/pre-commit"))
    interpreter = Path(sys.executable).as_posix()
    if " " in interpreter:
        raise SystemExit("Use a Python interpreter path without spaces for Git's shebang.")
    hook.parent.mkdir(exist_ok=True, parents=True)
    with hook.open("x", encoding="utf-8", newline="\n") as out:
        out.write(f"#!{interpreter}\n")
        out.write(Path(__file__).read_text(encoding="utf-8"))
    hook.chmod(0o755)
    print(f"Installed {hook}")


def pre_commit():
    generator = "tool/graphify.py"
    if not git("ls-files", "--", generator):
        return
    outputs = ["graphify-out/" + name for name in
               ("graph.json", "graph.html", "GRAPH_REPORT.md", "snapshot.json")]
    if git("diff", "--name-only", "--", generator):
        raise SystemExit("Review unstaged generator edits. See docs/graphify.md")
    command = [sys.executable, generator, "--staged"]
    if git("diff", "--name-only", "--", *outputs):
        # Never overwrite output edits from another session.
        command.append("--check")
    subprocess.run(command, check=True)
    git("add", "--", *outputs)


if __name__ == "__main__":
    if Path(__file__).name == "pre-commit":
        pre_commit()
    else:
        install()
