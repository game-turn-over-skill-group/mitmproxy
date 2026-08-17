from mitmproxy import proxy

def server_connect(data: proxy.server_hooks.ServerConnectionHookData):
    print("=== server_connect 被调用 ===")
    if data.server:
        print(f"data.server.address: {data.server.address}")
        print(f"data.server.sni: {data.server.sni}")
        print(f"data.server.port: {data.server.port}")
        # 尝试修改 sni
        try:
            data.server.sni = "tracker.rer.lol"
            print("修改 SNI 成功")
        except Exception as e:
            print(f"修改 SNI 失败: {e}")
    else:
        print("data.server 为空")
