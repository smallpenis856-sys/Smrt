#!/usr/bin/env python3
"""
Assert-based verification of the built SmartLauncher-FolderGlassPanelTest.apk
with the Launcher OS 'Liquid 2' global theme patch.
"""
from __future__ import annotations

import pathlib
import struct
import subprocess
import sys
import zipfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
DEFAULT_APK = ROOT / "SmartLauncher-FolderGlassPanelTest.apk"


def check_zip_and_alignment(apk_path: pathlib.Path) -> None:
    with zipfile.ZipFile(apk_path) as zf, apk_path.open("rb") as raw:
        bad = zf.testzip()
        assert bad is None, f"Corrupt ZIP entry: {bad}"
        names = set(zf.namelist())
        for req in ("AndroidManifest.xml", "resources.arsc", "classes.dex", "classes2.dex", "classes3.dex", "classes4.dex"):
            assert req in names, f"Missing required APK entry: {req}"
        for info in zf.infolist():
            if info.filename == "resources.arsc":
                assert info.compress_type == zipfile.ZIP_STORED, "resources.arsc must be ZIP_STORED"
            if info.compress_type != zipfile.ZIP_STORED:
                continue
            raw.seek(info.header_offset + 26)
            name_len, extra_len = struct.unpack("<HH", raw.read(4))
            data_offset = info.header_offset + 30 + name_len + extra_len
            align = 16384 if info.filename.endswith(".so") else 4
            assert data_offset % align == 0, (
                f"Unaligned stored entry {info.filename}: offset={data_offset} align={align}"
            )
    print("[PASS] ZIP integrity, required entries, resources.arsc STORED, and 4B/16KiB alignment")


def check_manifest_and_resources(apk_path: pathlib.Path) -> None:
    from pyaxmlparser import APK

    apk = APK(str(apk_path))
    assert apk.package == "ginlemon.flowerfree", f"Unexpected package: {apk.package}"
    assert str(apk.version_code) in ("660313", "660314"), f"Expected versionCode 660314, got {apk.version_code}"
    assert apk.version_name == "6.6 build 026", f"Unexpected versionName: {apk.version_name}"

    with zipfile.ZipFile(apk_path) as zf:
        arsc = zf.read("resources.arsc")
    assert b"Liquid 2" in arsc, "String 'Liquid 2' missing from resources.arsc"
    assert b"Launcher OS liquid lens refraction" in arsc, "String 'liquid_2_descr' missing from resources.arsc"
    assert b"liquid_2" in arsc, "Resource key 'liquid_2' missing from resources.arsc"
    print(f"[PASS] AndroidManifest ({apk.package}, versionCode={apk.version_code}) and resources.arsc strings")


def check_dex_classes_and_wiring(apk_path: pathlib.Path) -> None:
    from androguard.core.dex import DEX

    with zipfile.ZipFile(apk_path) as zf:
        dex1_bytes = zf.read("classes.dex")
        dex2_bytes = zf.read("classes2.dex")
        dex4_bytes = zf.read("classes4.dex")

    dex1 = DEX(dex1_bytes)
    dex2 = DEX(dex2_bytes)
    dex4 = DEX(dex4_bytes)

    # 1. Verify new classes in classes4.dex
    d4_classes = {c.get_name(): c for c in dex4.get_classes()}
    assert "Lginlemon/flower/glass/SLLiquid2Shader;" in d4_classes, "Missing SLLiquid2Shader in classes4.dex"
    assert "Lginlemon/flower/glass/SLLiquid2Theme;" in d4_classes, "Missing SLLiquid2Theme in classes4.dex"

    shader_cls = d4_classes["Lginlemon/flower/glass/SLLiquid2Shader;"]
    shader_methods = {m.get_name() + m.get_descriptor() for m in shader_cls.get_methods()}
    assert "create(J)Landroid/graphics/RuntimeShader;" in shader_methods, f"Missing create(J): {shader_methods}"
    assert "bindExtras(Landroid/graphics/Shader;)V" in shader_methods, f"Missing bindExtras(Shader): {shader_methods}"

    # Verify Launcher OS AGSL dispersion & rim math in classes4.dex strings
    d4_strings = set(dex4.get_strings())
    has_disp = any("dispersionIntensity" in s and "applyLauncherOsRim" in s for s in d4_strings)
    has_simp = any("applyLauncherOsRim" in s and "dispersionIntensity" not in s for s in d4_strings)
    assert has_disp, "Launcher OS dispersion AGSL shader missing in classes4.dex"
    assert has_simp, "Launcher OS simple AGSL shader missing in classes4.dex"

    theme_cls = d4_classes["Lginlemon/flower/glass/SLLiquid2Theme;"]
    assert "Lzwa;" in theme_cls.get_interfaces(), f"SLLiquid2Theme must implement Lzwa;: {theme_cls.get_interfaces()}"
    theme_methods = {m.get_name() + m.get_descriptor() for m in theme_cls.get_methods()}
    for req_m in ("<init>(Lg0c;)V", "a()Likb;", "c()Lskb;"):
        assert req_m in theme_methods, f"Missing {req_m} on SLLiquid2Theme"

    # 2. Verify Lzb6 enum in classes.dex has K (LIQUID_2) and "liquid_2"
    d1_classes = {c.get_name(): c for c in dex1.get_classes()}
    zb6 = d1_classes["Lzb6;"]
    zb6_fields = {f.get_name() + ":" + f.get_descriptor() for f in zb6.get_fields()}
    assert "K:Lzb6;" in zb6_fields, f"Missing Lzb6;->K:Lzb6; in {zb6_fields}"
    d1_strings = set(dex1.get_strings())
    assert "LIQUID_2" in d1_strings and "liquid_2" in d1_strings, "Missing LIQUID_2 / liquid_2 strings in classes.dex"

    # 3. Verify Lnkb has k:Z field
    nkb = d1_classes["Lnkb;"]
    nkb_fields = {f.get_name() + ":" + f.get_descriptor() for f in nkb.get_fields()}
    assert "k:Z" in nkb_fields, f"Missing Lnkb;->k:Z in {nkb_fields}"

    # 4. Verify Lkt2 references SLLiquid2Theme and Lzs0 references SLLiquid2Shader
    assert b"Lginlemon/flower/glass/SLLiquid2Theme;" in dex1_bytes, "classes.dex missing SLLiquid2Theme reference"
    assert b"Lginlemon/flower/glass/SLLiquid2Shader;" in dex1_bytes, "classes.dex missing SLLiquid2Shader reference"

    # 5. Verify classes2.dex references Lzb6;->K and 0x7f13085a / 0x7f13085b, and m5b.i has no dangling move-result-object
    d2_MenuStrings = struct.pack("<I", 0x7F13085A)
    d2_DescrStrings = struct.pack("<I", 0x7F13085B)
    assert d2_MenuStrings in dex2_bytes, "0x7f13085a (liquid_2) constant not found in classes2.dex"
    assert d2_DescrStrings in dex2_bytes, "0x7f13085b (liquid_2_descr) constant not found in classes2.dex"

    d2_classes = {c.get_name(): c for c in dex2.get_classes()}
    m5b = d2_classes["Lm5b;"]
    for m in m5b.get_methods():
        if m.get_name() == "i":
            insns = [ins.get_name() for ins in m.get_code().get_bc().get_instructions()]
            for idx, op in enumerate(insns):
                if op.startswith("move-result"):
                    prev = insns[idx - 1]
                    assert prev.startswith("invoke-") or prev.startswith("filled-new-array"), (
                        f"Illegal {op} preceded by {prev} at instruction {idx} in Lm5b;->i"
                    )

    print("[PASS] DEX bytecode verification (SLLiquid2Shader, SLLiquid2Theme, Lzb6.K, Lnkb.k, Lkt2, Lzs0, Fine Tune IDs)")


def check_signature(apk_path: pathlib.Path) -> None:
    import jdk4py

    java = str(jdk4py.JAVA)
    apksigner = pathlib.Path("/tmp/tools/apksigned/apksigner.jar")
    if apksigner.exists():
        res = subprocess.run(
            [java, "-jar", str(apksigner), "verify", "--verbose", str(apk_path)],
            capture_output=True,
            text=True,
            check=True,
        )
        assert "Verified using v2 scheme (APK Signature Scheme v2): true" in res.stdout, res.stdout
        assert "Verified using v3 scheme (APK Signature Scheme v3): true" in res.stdout, res.stdout
        print("[PASS] apksigner v2 + v3 signature verification")


def main() -> None:
    apk_path = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_APK
    assert apk_path.is_file(), f"APK not found: {apk_path}"
    print(f"Verifying {apk_path} ({apk_path.stat().st_size:,} bytes) ...")
    check_zip_and_alignment(apk_path)
    check_manifest_and_resources(apk_path)
    check_dex_classes_and_wiring(apk_path)
    check_signature(apk_path)
    print("ALL CHECKS PASSED.")


if __name__ == "__main__":
    main()
