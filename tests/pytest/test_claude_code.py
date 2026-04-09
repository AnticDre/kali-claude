import os
import pytest


def test_claude_on_path(which):
    assert which("claude") is not None, "Claude Code CLI not installed"


def test_claude_version(run_cmd):
    result = run_cmd(["claude", "--version"])
    assert result.returncode == 0
    assert result.stdout.strip() != ""


def test_node_version(run_cmd):
    result = run_cmd(["node", "--version"])
    assert result.returncode == 0
    assert result.stdout.startswith(("v20.", "v22.")), f"unexpected node version: {result.stdout}"


@pytest.mark.skipif(
    not os.environ.get("ANTHROPIC_API_KEY"),
    reason="ANTHROPIC_API_KEY not set; skipping live auth check",
)
def test_api_key_present():
    key = os.environ["ANTHROPIC_API_KEY"]
    assert key.startswith("sk-"), "ANTHROPIC_API_KEY does not look like a valid key"
