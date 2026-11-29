"""Package the installer for the published v1.17.4 ZIP updater."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile


def prepare(directory, compiler):
    manifest = json.loads((directory / "installer-update.json").read_text(encoding="utf-8"))
    installer = directory / manifest["asset"]
    with installer.open("rb") as stream:
        if hashlib.file_digest(stream, "sha256").hexdigest() != manifest["sha256"]:
            raise ValueError("Installer checksum mismatch")

    root = Path(__file__).resolve().parents[1]
    package = directory / "CoD2ChatTranslator_Update.zip"
    # v1.17.4 always launches the original executable after unpacking the ZIP.
    with tempfile.TemporaryDirectory() as scratch:
        metadata = Path(scratch) / "Payload.cs"
        metadata.write_text(
            'internal static class BridgePayload { internal const string Sha256 = "' +
            manifest["sha256"] + '"; }\n',
            encoding="ascii",
        )
        launcher = Path(scratch) / "CoD2ChatTranslator.exe"
        subprocess.run([
            str(compiler), "/nologo", "/target:winexe", "/optimize+",
            "/reference:System.Windows.Forms.dll", f"/win32icon:{root / 'assets/app.ico'}",
            f"/out:{launcher}", str(root / "installer/LegacyZipBridge.cs"), str(metadata),
        ], check=True)
        # Inno already compresses the payload.
        with zipfile.ZipFile(package, "w") as archive:
            archive.write(launcher, launcher.name)
            archive.write(installer, "CoD2ChatTranslator_Bridge_Setup.exe")
    with package.open("rb") as stream:
        manifest.update(asset=package.name, sha256=hashlib.file_digest(stream, "sha256").hexdigest())
    (directory / "update.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    prepare(Path(sys.argv[1]), Path(sys.argv[2]))
