from mitmproxy import tls

def tls_clienthello(data):
    print("=== 调试信息 ===")
    print("可用属性:", dir(data))
    # 尝试常见的属性名
    for attr in ['sni', 'server_name', 'servername', 'host', 'server', 'client_hello']:
        if hasattr(data, attr):
            print(f"找到属性: {attr} = {getattr(data, attr)}")
    print("================")