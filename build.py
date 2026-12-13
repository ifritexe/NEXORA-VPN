import base64
from pathlib import Path
from subprocess import run

source = Path('vpn.ps1').read_text(encoding='utf8')
source = source.replace('@ICON@',base64.b64encode(Path('small.png').read_bytes()).decode())
assert '"' not in source
command = 'powershell.exe -NoLogo -NoProfile -STA -Command "& {\n' + source + '}"\0'
Path('cmd').write_bytes(command.encode('utf-16le'))
Path('suffix').write_bytes(r'\WindowsPowerShell\v1.0\powershell.exe'.encode('utf-16le'))
run(['as', 'app.s', '-o', 'app.o'], check=True)
run(['ld','-mi386pep','--image-base','0x400000','--subsystem','windows','-e','start','-s','app.o','-o','NEXORA-VPN-2.2.exe'],check=True)
