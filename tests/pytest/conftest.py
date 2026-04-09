import shutil
import subprocess
import pytest


def _which(binary: str) -> str | None:
    return shutil.which(binary)


@pytest.fixture(scope="session")
def run_cmd():
    def _run(args, check=False, timeout=30):
        return subprocess.run(
            args,
            capture_output=True,
            text=True,
            check=check,
            timeout=timeout,
        )
    return _run


@pytest.fixture(scope="session")
def which():
    return _which
