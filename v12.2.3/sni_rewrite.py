from mitmproxy import proxy

def server_connect(data: proxy.server_hooks.ServerConnectionHookData):
    # 检查 data.server 和 data.server.sni 是否存在
    if data.server and data.server.sni:
        original_sni = data.server.sni
        # 匹配 rer.lol 主域名及所有子域名
        if original_sni == "rer.lol" or original_sni.endswith(".rer.lol"):
            data.server.sni = "tracker.rer.lol"
            print(f"[SNI 修改] {original_sni} -> tracker.rer.lol")
