#!/usr/bin/env python3
"""Align uncompressed APK entries before signing, without Android build-tools.

Uncompressed entries are aligned to four bytes. Native libraries are aligned to
``page_size`` (16 KiB by default) so they can be loaded directly on modern
Android devices. Run this only on an unsigned APK; signing happens afterwards.
"""
from __future__ import annotations

import argparse
import copy
import struct
import sys
import zipfile
from pathlib import Path

ALIGNMENT_EXTRA_ID = 0xD935
LOCAL_FILE_HEADER = struct.Struct("<IHHHHHIIIHH")
LOCAL_FILE_HEADER_SIGNATURE = 0x04034B50


def _local_data_offset(archive: zipfile.ZipFile, info: zipfile.ZipInfo) -> int:
    """Return the payload offset from the local header, not central metadata."""
    fp = archive.fp
    if fp is None:
        raise ValueError("ZIP archive is closed")
    fp.seek(info.header_offset)
    header = fp.read(LOCAL_FILE_HEADER.size)
    if len(header) != LOCAL_FILE_HEADER.size:
        raise ValueError(f"Truncated local file header for {info.filename}")
    fields = LOCAL_FILE_HEADER.unpack(header)
    if fields[0] != LOCAL_FILE_HEADER_SIGNATURE:
        raise ValueError(f"Bad local file header for {info.filename}")
    name_length, extra_length = fields[-2:]
    return info.header_offset + LOCAL_FILE_HEADER.size + name_length + extra_length


def _target_alignment(info: zipfile.ZipInfo, page_size: int) -> int | None:
    if info.compress_type != zipfile.ZIP_STORED:
        return None
    if info.filename.startswith("lib/") and info.filename.endswith(".so"):
        return page_size
    return 4


def check_alignment(path: Path, page_size: int = 16_384) -> int:
    """Raise on a misaligned stored entry; return how many were checked."""
    checked = 0
    with zipfile.ZipFile(path, "r") as archive:
        for info in archive.infolist():
            alignment = _target_alignment(info, page_size)
            if alignment is None:
                continue
            checked += 1
            offset = _local_data_offset(archive, info)
            if offset % alignment:
                raise ValueError(
                    f"{info.filename} payload offset {offset} is not aligned to {alignment} bytes"
                )
    return checked


def align_apk(source: Path, destination: Path, page_size: int = 16_384) -> int:
    """Rewrite an unsigned APK with valid local extra-field alignment padding."""
    if source.resolve() == destination.resolve():
        raise ValueError("Input and output paths must be different")
    destination.parent.mkdir(parents=True, exist_ok=True)
    aligned = 0
    with zipfile.ZipFile(source, "r") as original:
        with zipfile.ZipFile(destination, "w", allowZip64=True) as output:
            output.comment = original.comment
            for source_info in original.infolist():
                info = copy.copy(source_info)
                alignment = _target_alignment(info, page_size)
                if alignment is not None:
                    encoded_name, _ = info._encodeFilenameFlags()
                    base_offset = (
                        output.fp.tell()
                        + LOCAL_FILE_HEADER.size
                        + len(encoded_name)
                        + len(info.extra)
                    )
                    if base_offset % alignment:
                        extra_size = (-base_offset) % alignment
                        if extra_size < 4:
                            extra_size += alignment
                        padding_size = extra_size - 4
                        if padding_size > 0xFFFF:
                            raise ValueError(
                                f"Required padding too large for {info.filename}: {padding_size}"
                            )
                        info.extra += struct.pack(
                            "<HH", ALIGNMENT_EXTRA_ID, padding_size
                        ) + bytes(padding_size)
                        aligned += 1
                output.writestr(
                    info,
                    original.read(source_info),
                    compress_type=source_info.compress_type,
                )

    checked = check_alignment(destination, page_size)
    if checked == 0:
        raise ValueError("APK contains no uncompressed entries to verify")
    return aligned


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="unsigned input APK")
    parser.add_argument("destination", type=Path, nargs="?", help="aligned output APK")
    parser.add_argument(
        "--page-size", type=int, default=16_384,
        help="alignment for uncompressed native libraries (default: 16384)",
    )
    parser.add_argument(
        "--check", action="store_true",
        help="verify alignment without rewriting (destination must be omitted)",
    )
    args = parser.parse_args()
    if args.page_size < 4 or args.page_size & (args.page_size - 1):
        parser.error("--page-size must be a power of two of at least 4")
    if args.check:
        if args.destination is not None:
            parser.error("destination must be omitted with --check")
        try:
            checked = check_alignment(args.source, args.page_size)
        except (OSError, ValueError, zipfile.BadZipFile) as exc:
            print(f"Alignment check failed: {exc}", file=sys.stderr)
            return 1
        print(f"Alignment check passed for {checked} uncompressed APK entries.")
        return 0
    if args.destination is None:
        parser.error("destination is required unless --check is used")
    try:
        aligned = align_apk(args.source, args.destination, args.page_size)
    except (OSError, ValueError, zipfile.BadZipFile) as exc:
        print(f"APK alignment failed: {exc}", file=sys.stderr)
        return 1
    print(
        f"Aligned {aligned} uncompressed entries; all stored entries pass 4-byte alignment and native libraries pass {args.page_size}-byte alignment."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
