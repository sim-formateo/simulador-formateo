# Notas del entorno de trabajo

## /tmp no es almacenamiento

El entorno donde se preparan y se prueban los archivos se reinicia con frecuencia y **borra /tmp** en cada reinicio. No es un directorio temporal de larga vida: lo que se deja ahi se pierde sin aviso.

Ya paso: el 9 de diciembre se descargaron ahi los tres ISOs del simulador (23.9 GB en total) y, tras un reinicio, ya no estaban. Eran la unica copia, asi que hubo que descartarlos.

Reglas para la proxima vez:

- Lo que deba sobrevivir va en el directorio personal (`~`) o en el repo, nunca en `/tmp`.
- Las descargas grandes se hacen con reanudacion (`curl -C -`) y se verifican con `sha256sum` antes de darlas por buenas.
- Los scripts auxiliares (por ejemplo, el que sube archivos a Drive) tambien van en `~`.

## ISOs

Los ISOs no se guardan en el repo ni en el Drive del usuario por ahora: cada sesion los baja Microsoft segun `VERSION` y `LANGUAGE` de dockur. Si algun dia se quieren cachear, la copia tiene que vivir fuera de `/tmp` y el codespace necesita poder leerla sin credenciales.
