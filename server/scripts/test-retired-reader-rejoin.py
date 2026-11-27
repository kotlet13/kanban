#!/usr/bin/env python3
"""Exercise an actual pre-cutover signed scope across an offline plugin upgrade."""
from pathlib import Path
import subprocess
import tempfile

repo = Path(__file__).resolve().parents[2]
baseline = "dff686ec2ea335d7b7a78e2a606dcc5a5261f232"
image = "jivie-reminder-crypto-diagnostic:20261105"
with tempfile.TemporaryDirectory(prefix="jivie-retired-reader-") as scratch:
    archive = subprocess.check_output(
        ["git", "archive", f"{baseline}:server/plugins/FamilyHub"], cwd=repo
    )
    subprocess.run(["tar", "-xf", "-", "-C", scratch], input=archive, check=True)

    run = ["docker", "run", "--rm", "--pull=never", "--network", "none", "--tmpfs", "/tmp"]
    for source, dest in [
        (scratch, "/baseline"),
        (repo / "server/plugins/FamilyHub", "/current"),
        (repo / "server/tests", "/familyhub-tests"),
        (repo / "server/dev-config.php", "/familyhub-dev-config.php"),
        (repo / "server/crypto-test-config.php", "/var/www/app/config.php"),
    ]:
        run.extend(["--mount", f"type=bind,src={source},dst={dest},readonly"])
    run.extend(["--entrypoint", "sh", image, "-ec", """
        ln -s /baseline /var/www/app/plugins/FamilyHub
        php /familyhub-tests/retired-reader-rejoin-integration.php seed
        ln -sfn /current /var/www/app/plugins/FamilyHub
        php /familyhub-tests/retired-reader-rejoin-integration.php upgrade
    """])
    subprocess.run(run, check=True)
