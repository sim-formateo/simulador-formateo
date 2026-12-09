# Simulador de Formateo e Instalacion de Windows

Simulador para practicar la instalacion de Windows desde cero: arranque desde la BIOS virtual, particionado, formateo de discos e instalacion del sistema, todo desde el navegador. Puedes repetir el proceso tantas veces como quieras, siempre con una maquina limpia.

Todo corre gratis: la maquina virtual vive en GitHub Codespaces (cuota gratuita mensual) y el panel de control en Cloudflare Workers (plan gratuito). Sin tarjetas ni pagos.

Ediciones incluidas (en espanol, ISO oficiales de Microsoft):

- Windows 11 Pro
- Windows 11 Enterprise
- Windows Server 2025
- Practica BIOS: instalacion 100% manual desde el arranque, para practicar BIOS/UEFI, particiones y formateo

## Panel de control (hub)

El hub es la forma facil de usar el simulador: crea, enciende, detiene y renueva sesiones, muestra las horas gratuitas restantes y abre la pantalla de Windows dentro de la misma pagina (adaptada a celular, vertical y horizontal). Se puede instalar como app (PWA) en iOS y Android.

- Crear sesion: eliges la edicion y el hub crea el codespace por ti.
- Ver aqui / Abrir pantalla: el escritorio de Windows en el navegador, con capa tactil (el cursor aparece un poco arriba del dedo para no taparlo).
- Auto-renovar: si la sesion se apaga por inactividad, el hub la vuelve a encender solo.
- Tiempo restante: cada sesion muestra cuantos minutos le quedan a su pantalla compartida.
- Corte de seguridad: el hub bloquea sesiones nuevas antes de agotar la cuota gratuita mensual (120 horas-nucleo; el hub se detiene con 10 de margen y maximo 2 sesiones a la vez).

## Como usarlo (directo desde GitHub, sin hub)

1. Arriba de la lista de archivos, toca el boton verde **Code**, pestana **Codespaces**, y luego **Create codespace on main** (si te pregunta configuracion, elige la edicion de Windows que quieras practicar).
2. Espera a que se arme el espacio de trabajo. La primera vez, Windows se descarga e instala completamente solo: toma entre 15 y 30 minutos. Puedes ver el avance en la terminal.
3. Cuando la terminal deje de avanzar, abre la pestana **PORTS**, busca el puerto **8006** y toca el icono del mundo (abrir en el navegador). Ahi veras la pantalla de la maquina virtual y podras usarla con el mouse y el teclado.
4. Usuario de Windows: `Docker`. Contrasena: `admin`.

## Practica BIOS (instalacion manual)

La variante **Practica BIOS** arranca la maquina sin instalacion automatica: te recibe el gestor de arranque y haces todo el proceso a mano, como en una PC real (particionar, formatear, instalar). Se elige al crear el codespace o desde el hub.

## Agente del hub (scripts/agente-hub.sh)

Cada codespace creado con este repositorio arranca un pequeno agente que:

1. Abre un tunel gratuito (pinggy) hacia el visor de la maquina virtual.
2. Lo registra en el hub para que el boton "Ver aqui" funcione.
3. Renueva el tunel solo cada 45 minutos, sin que tengas que tocar nada.

No guarda contrasenas ni llaves: se identifica con el nombre aleatorio del codespace.

## ISOs propias (opcional)

Por defecto la imagen descarga los ISO oficiales desde los servidores de Microsoft. Si tienes los ISO en una carpeta de Google Drive, puedes montarlos en el codespace para acelerar la descarga; el instalador usa Microsoft como respaldo si un archivo falta.

## Para empezar de nuevo (ciclo limpio)

- **Borrar el codespace**: entra a github.com/codespaces, elimina el espacio y crea uno nuevo. Instalacion completamente nueva.
- **Dentro del mismo espacio**: abre una terminal y ejecuta:

  ```bash
  docker stop windows
  sudo rm -rf /workspaces/simulador-formateo/.devcontainer/windows
  docker start windows
  ```

  La maquina arranca de nuevo desde cero, como si acabaras de encenderla por primera vez.

## Limites

- Cuota gratuita de Codespaces: 120 horas-nucleo y 15 GB de almacenamiento al mes (se renueva cada mes).
- El espacio se apaga solo despues de un rato sin uso. No es un servidor permanente: es un simulador de practica por sesiones.
- La maquina virtual es de practica; nada de lo que instales en ella se conserva si borras el espacio.

Basado en el proyecto de codigo abierto dockur/windows (licencia MIT).
