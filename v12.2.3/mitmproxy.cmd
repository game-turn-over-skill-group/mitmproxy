
@echo off

cd /d "E:\Github\mitmproxy\v12.2.3"

:: 带图形界面（mitmproxy）
:: mitmproxy -s sni_rewrite.py --listen-port 8888 --mode socks5 -q

:: 无界面后台运行（mitmdump），推荐（省资源）
:: mitmdump -s sni_rewrite.py --listen-port 8888 --mode socks5 -q

:: 模拟游览器指纹+修改SNI [图形界面]
mitmproxy -s "sni_rewrite.py" --listen-port 8888 --mode socks5 --set tls_version_client_min=TLS1_3 --set connection_strategy=lazy --set tls_ciphers_client="ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305"

:: 模拟游览器指纹+修改SNI [无界面后台模式]
:: mitmdump -s "sni_rewrite.py" --listen-port 8888 --mode socks5 --set tls_version_client_min=TLS1_3 --set connection_strategy=lazy --set tls_ciphers_client="ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305" -q
