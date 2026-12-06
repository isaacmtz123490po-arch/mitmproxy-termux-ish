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

## Asistente local de programación (solo Termux)

La función es opcional y va separada del proxy. El asistente está configurado como tutor: explica el código paso a paso, ayuda a depurar y puede proponer ejercicios. No hay aprendizaje ilimitado ni reentrenamiento automático; su capacidad depende del modelo, el hardware, la memoria disponible y su licencia. Para darle continuidad entre sesiones, el script usa un archivo local de apuntes que tú controlas: esos apuntes se añaden como contexto en cada inicio y no se suben al repo. Edita tus apuntes con `sh scripts/coder-notes.sh`. No guardes secretos en ellos. Instala llama.cpp con el paquete de Termux:

```sh
sh scripts/install-coder.sh
```

Consigue por tu cuenta un modelo compatible en formato GGUF, respetando su licencia, y ejecútalo indicando la ruta local:

```sh
sh scripts/coder.sh /ruta/al/modelo.gguf
```

También puedes definir `LLAMA_MODEL` y ejecutar el script sin argumento. Los modelos pueden ocupar varios GB; elige un modelo pequeño/cuántico que quepa en la RAM disponible y conserva espacio para Android. El contexto predeterminado es de 4096 tokens; si falta memoria, usa `LLAMA_CTX_SIZE=2048 sh scripts/coder.sh /ruta/al/modelo.gguf`. La velocidad y compatibilidad varían según el dispositivo. El modelo y las conversaciones se procesan localmente por llama.cpp; el script no descarga ni envía conversaciones a un servicio remoto.

iSH no está incluido para el asistente de IA: por sus límites de emulación/compatibilidad no prometemos que pueda ejecutar llama.cpp. El resto del repo sigue separado.
