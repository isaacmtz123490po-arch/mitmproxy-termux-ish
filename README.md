# mitmproxy móvil: Termux / iSH

Scripts para intentar instalar y arrancar mitmproxy. El certificado CA se genera localmente al iniciar por primera vez; este repo no distribuye certificados ni claves privadas.

## Termux

```sh
sh scripts/install.sh
sh scripts/start.sh
```

Al arrancar muestra localmente el nombre/modelo del dispositivo, sistema, arquitectura, RAM, almacenamiento disponible y versión de mitmproxy; luego presenta una animación breve en terminales interactivas. En iSH algunos datos pueden aparecer como no disponibles si el entorno no los expone. El proxy escucha por defecto en `127.0.0.1:8080`, solo en el dispositivo. Para permitir conexiones desde la red local, usa `sh scripts/start.sh --lan`; úsalo únicamente en una red de confianza y con dispositivos propios o autorizados.

Exporta el certificado público después de iniciar mitmproxy una vez:

```sh
sh scripts/export-ca.sh
```

Queda en `certs/mitmproxy-ca-cert.pem`, excluido de Git. No compartas `~/.mitmproxy/mitmproxy-ca.pem`: es la clave privada de la CA.

## iSH (iOS)

El instalador prueba primero el paquete Alpine `mitmproxy` y, si no está disponible, intenta Python/pip. **No se garantiza que funcione en iSH**: iSH emula una arquitectura/entorno Alpine reducido y mitmproxy o sus dependencias pueden no tener paquetes compatibles o no compilar. Si la instalación falla, el script informa el error en lugar de dejar una instalación a medias. La documentación oficial de mitmproxy no lista iSH como plataforma soportada.

## Seguridad

- No subas ni compartas `~/.mitmproxy/mitmproxy-ca.pem` (clave privada).
- Confía en la CA solo en dispositivos tuyos/de prueba y retírala al terminar.
- No interceptes tráfico de terceros ni instales la CA en dispositivos ajenos.
- `--lan` expone el proxy en la red local.

## Asistente local coder preentrenado (solo Termux)

Esta opción usa un modelo ya entrenado para programación: **Qwen2.5-Coder-1.5B-Instruct**, cuantizado Q4_K_M en formato GGUF. No tienes que crear apuntes ni entrenarlo. La descarga del modelo es aparte de la instalación del proxy y ocupa almacenamiento; usa Wi-Fi y deja espacio libre. Su velocidad/calidad dependen del dispositivo y el modelo es más pequeño que los que corren en una computadora.

Instala llama.cpp y el descargador:

```sh
sh scripts/install-coder.sh
```

Descarga el modelo coder desde su repositorio oficial en Hugging Face:

```sh
sh scripts/download-coder-model.sh
```

Inicia el asistente local:

```sh
sh scripts/coder.sh
```

Por defecto usa 2048 tokens de contexto para limitar el uso de RAM. Si quieres usar otro modelo GGUF, pásale la ruta: `sh scripts/coder.sh /ruta/al/modelo.gguf`. La conversación se procesa localmente por llama.cpp; el script no envía prompts a una API remota.

iSH no está soportado para ejecutar este modelo local de forma fiable.
