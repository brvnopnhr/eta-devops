import requests
import time
import sys

URL = "http://app:8080"
MAX_RETRIES = 10

print("Aguardando o serviço web iniciar...")

for i in range(1, MAX_RETRIES + 1):
    try:
        response = requests.get(URL, timeout=2)
        print(f"Tentativa {i}: status HTTP {response.status_code}")

        if response.status_code == 200:
            data = response.json()
            print(f"Resposta JSON: {data}")

            if data.get("status") == "ok":
                print("✅ Teste passou!")
                sys.exit(0)
    except Exception as e:
        print(f"Tentativa {i}: erro ao conectar ou processar resposta ({e})")

    time.sleep(2)

print("❌ Teste falhou: resposta incorreta ou serviço indisponível.")
sys.exit(1)