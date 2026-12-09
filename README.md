# Simulador de Formateo e Instalacion de Windows

Un simulador para practicar la instalacion de Windows desde cero: arranque desde la BIOS virtual, particionado, formateo de discos e instalacion del sistema, todo desde el navegador. Puedes repetir el proceso tantas veces como quieras, siempre con una maquina limpia.

Ediciones incluidas (en espanol, ISO oficiales de Microsoft):

- Windows 11 Pro
- Windows 11 Enterprise
- Windows Server 2025

## Como usarlo

1. Arriba de la lista de archivos, toca el boton verde **Code**, pestana **Codespaces**, y luego **Create codespace on main** (si te pregunta configuracion, elige la edicion de Windows que quieras practicar).
2. Espera a que se arme el espacio de trabajo. La primera vez, Windows se descarga e instala completamente solo: toma entre 15 y 30 minutos. Puedes ver el avance en la terminal.
3. Cuando la terminal deje de avanzar, abre la pestana **PORTS**, busca el puerto **8006** y toca el icono del mundo (abrir en el navegador). Ahi veras la pantalla de la maquina virtual y podras usarla con el mouse y el teclado.
4. Usuario de Windows: `Docker`. Contrasena: `admin`.

## Para empezar de nuevo (ciclo limpio)

Quieres practicar otra vez desde la BIOS? Tienes dos caminos:

- **Borrar el codespace**: entra a github.com/codespaces, elimina el espacio y crea uno nuevo. Instalacion completamente nueva.
- **Dentro del mismo espacio**: abre una terminal y ejecuta:

  ```bash
  docker stop windows
  sudo rm -rf /workspaces/simulador-formateo/.devcontainer/windows
  docker start windows
  ```

  La maquina arranca de nuevo desde cero, como si acabaras de encenderla por primera vez.

## Limites

- Corre gratis en GitHub Codespaces con la cuota gratuita mensual de las cuentas personales (unas 30 horas de uso al mes en la maquina estandar).
- El espacio se apaga solo despues de un rato sin uso. No es un servidor permanente: es un simulador de practica por sesiones.
- La maquina virtual es de practica; nada de lo que instales en ella se conserva si borras el espacio.

Basado en el proyecto de codigo abierto dockur/windows (licencia MIT).
