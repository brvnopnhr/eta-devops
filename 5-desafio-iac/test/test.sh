#!/bin/sh

echo "Aguardando o serviço app iniciar..."

# Espera o serviço app ficar disponível
for i in $(seq 1 10); do
    STATUS=$(curl -s http://app:8080)
    echo "Tentativa $i: $STATUS"
    echo "$STATUS" | grep -E '"status"\s*:\s*"ok"' && echo "✅ Teste passou!" && exit 0
    sleep 2
done

echo "❌ Teste falhou: resposta incorreta ou serviço indisponível."
exit 1
