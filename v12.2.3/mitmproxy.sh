#!/bin/bash
cd "$(dirname "$0")"
./mitmproxy.exe -s "./sni_rewrite.py" --listen-port 8888 --mode socks5 --set tls_version_client_min=TLS1_3 --set connection_strategy=lazy --set tls_ciphers_client="ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305"
