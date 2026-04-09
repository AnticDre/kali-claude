import pytest

TOP10_BINARIES = [
    "nmap",
    "sqlmap",
    "hydra",
    "john",
    "msfconsole",
    "aircrack-ng",
    "responder",
    "wireshark",
    "burpsuite",
]


@pytest.mark.parametrize("binary", TOP10_BINARIES)
def test_binary_on_path(which, binary):
    assert which(binary) is not None, f"{binary} not found on PATH"


def test_nmap_version(run_cmd):
    result = run_cmd(["nmap", "--version"])
    assert result.returncode == 0
    assert "Nmap version" in result.stdout


def test_sqlmap_version(run_cmd):
    result = run_cmd(["sqlmap", "--version"])
    assert result.returncode == 0


def test_john_runs(run_cmd):
    result = run_cmd(["john"])
    assert "John the Ripper" in result.stdout or "John the Ripper" in result.stderr


def test_w3m_present(which):
    assert which("w3m") is not None
