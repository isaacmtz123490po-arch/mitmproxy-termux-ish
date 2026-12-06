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
