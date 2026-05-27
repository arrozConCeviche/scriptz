#!/bin/bash

# Configuración
NET="192.168.1"        # Cambia por tu segmento (sin el último octeto)
MIN_DELAY=1            # Tiempo mínimo de espera en segundos
MAX_DELAY=4            # Tiempo máximo de espera en segundos

echo "[+] Iniciando descubrimiento en la red ${NET}.0/24 de forma pausada..."

# Generar la lista de IPs del 1 al 254 de forma aleatoria (barajado)
# Esto evita el escaneo secuencial lineal, que es altamente detectable.
for i in $(shuf -i 1-254); do
    IP="${NET}.${i}"
    
    # Enviar un único ping con timeout de 1 segundo
    ping -c 1 -W 1 "$IP" > /dev/null 2>&1
    
    if [ $? -eq 0 ]; then
        echo "[*] Host activo encontrado: $IP"
    fi
    
    # Calcular y aplicar el jitter (retraso aleatorio)
    SLEEP_TIME=$(shuf -i $MIN_DELAY-$MAX_DELAY -n 1)
    sleep "$SLEEP_TIME"
done

echo "[+] Descubrimiento finalizado."