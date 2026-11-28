"""Replace only the pill helper and version code in the 660312 APK."""
from pathlib import Path
from zipfile import ZipFile
import struct,sys
source,target,dex=map(Path,sys.argv[1:])
assert source.resolve()!=target.resolve()
sigs={'META-INF/LAUNCHER.SF','META-INF/LAUNCHER.RSA','META-INF/MANIFEST.MF'}
with ZipFile(source) as src, ZipFile(target,'w') as dst:
    assert src.namelist().count('classes6.dex')==1
    for entry in src.infolist():
        name=entry.filename
        if name in sigs: continue
        data=src.read(entry)
        if name=='classes6.dex': data=dex.read_bytes()
        if name=='AndroidManifest.xml':
            old=struct.pack('<I',660312);new=struct.pack('<I',660313)
            assert data.count(old)==1
            i=data.index(old)
            assert data[i-4:i]==b'\x08\x00\x00\x10'
            data=data[:i]+new+data[i+4:]
        dst.writestr(entry,data)
