# Instalación y configuración del servidor FTP con ProFTPD y MariaDB en AWS

## 1. Introducción

En esta práctica se ha desplegado un servidor FTP utilizando ProFTPD en una instancia EC2 de AWS. La autenticación de los usuarios se realiza mediante una base de datos MariaDB instalada en una segunda instancia.

También se ha configurado el acceso anónimo, el modo pasivo, el aislamiento de los usuarios en sus directorios y la conexión segura mediante FTPS.

## 2. Infraestructura utilizada

Se han utilizado dos instancias EC2 con Ubuntu:

| Servidor | Función | Dirección IP privada |
|---|---|---|
| Servidor FTP | ProFTPD | 172.31.37.207 |
| Servidor de base de datos | MariaDB | 172.31.47.72 |

La dirección IP pública utilizada para acceder al servidor FTP durante las pruebas ha sido `52.91.74.60`.

Estas direcciones corresponden al entorno de prácticas y pueden cambiar si se recrean las instancias.

## 3. Instalación de MariaDB

En la instancia destinada a la base de datos se instaló MariaDB:

```bash
sudo apt update
sudo apt install mariadb-server -y
```

Se configuró el servicio para permitir conexiones desde la red privada de AWS, utilizando la dirección IP privada del servidor.

Se creó una base de datos llamada `ftpdb` y una tabla llamada `ftpusers` para almacenar los usuarios virtuales del servidor FTP.

La tabla contiene los siguientes campos:

- `id`: identificador del usuario.
- `userid`: nombre de usuario.
- `passwd`: contraseña cifrada.
- `uid` y `gid`: identificadores de usuario y grupo.
- `homedir`: directorio personal.
- `shell`: shell asignada.
- `enabled`: indica si la cuenta está habilitada.
- `login_count`: número de inicios de sesión.
- `last_login`: fecha del último acceso.

También se creó el usuario de base de datos `proftpd`, con permisos para consultar y actualizar la tabla de usuarios.

## 4. Instalación de ProFTPD

En la instancia FTP se instalaron los paquetes necesarios:

```bash
sudo apt update
sudo apt install proftpd-basic proftpd-mod-mysql mariadb-client -y
```

Se comprobó que ProFTPD disponía del módulo de conexión con MySQL/MariaDB.

## 5. Configuración de la conexión con MariaDB

Se creó el archivo de configuración SQL:

```bash
sudo nano /etc/proftpd/sql.conf
```

En él se configuró la conexión con la base de datos remota, el método de autenticación y la tabla que contiene los usuarios.

La contraseña de la base de datos se ha omitido por seguridad. En la configuración real debe utilizarse la contraseña correspondiente.

## 6. Configuración del servidor FTP

Se modificó el archivo principal:

```bash
sudo nano /etc/proftpd/proftpd.conf
```

Se configuraron los siguientes aspectos:

- Nombre del servidor personalizado.
- Puerto de control FTP: 21.
- Modo pasivo, utilizando los puertos 49152-65534.
- Autenticación de usuarios mediante MariaDB.
- Aislamiento de los usuarios en sus directorios personales mediante `DefaultRoot ~`.
- Mensaje de bienvenida personalizado.
- Acceso anónimo de solo lectura.

Se configuró el acceso anónimo en el directorio `/srv/ftp/anonymous`, permitiendo consultar y descargar archivos, pero no subir ni modificar contenido.

## 7. Creación de usuarios virtuales

Se creó el usuario virtual `alumno` en la tabla `ftpusers`.

Sus datos de configuración fueron:

| Parámetro | Valor |
|---|---|
| Usuario | alumno |
| UID | 2001 |
| GID | 2001 |
| Directorio personal | /srv/ftp/alumno |
| Shell | /bin/false |
| Cuenta habilitada | Sí |

La contraseña se almacenó cifrada en la base de datos y no se incluye en este repositorio.

## 8. Configuración del modo pasivo y firewall

Se configuró el rango de puertos pasivos:

```apache
PassivePorts 49152 65534
```

También se habilitaron en el firewall del servidor los puertos necesarios:

- TCP 21: conexión de control FTP.
- TCP 49152-65534: conexiones de datos en modo pasivo.
- TCP 22: administración mediante SSH.

En el grupo de seguridad de AWS se configuraron las reglas correspondientes, restringiendo el acceso externo a la dirección IP autorizada durante las pruebas.

## 9. Configuración de FTPS

Se habilitó el módulo TLS de ProFTPD y se generó un certificado autofirmado para cifrar las conexiones.

Se configuró FTPS para exigir una conexión protegida mediante TLS.

Los archivos de la clave privada y el certificado se almacenan en el servidor y no se incluyen en el repositorio.

## 10. Pruebas realizadas

Durante la práctica se realizaron las siguientes comprobaciones:

- Conexión entre el servidor FTP y MariaDB.
- Comprobación de la tabla de usuarios virtuales.
- Inicio de sesión con el usuario `alumno`.
- Comprobación del aislamiento del directorio personal.
- Acceso anónimo al servidor.
- Comprobación de que el usuario anónimo no puede subir archivos.
- Configuración y comprobación del servicio ProFTPD.
- Captura de tráfico entre el servidor FTP y MariaDB mediante `tcpdump`.

La prueba de conexión FTPS desde la red del instituto no pudo completarse debido a las restricciones de acceso por dirección IP del grupo de seguridad de AWS. Por tanto, no se considera una conexión externa FTPS verificada.

## 11. Seguridad

Se han tenido en cuenta las siguientes medidas:

- Las contraseñas de los usuarios FTP se almacenan cifradas.
- La contraseña de MariaDB no se publica.
- La clave privada del certificado TLS no se comparte.
- La clave privada SSH de AWS no se incluye en el repositorio.
- El usuario anónimo no tiene permisos de escritura.
- Los usuarios virtuales permanecen aislados en sus directorios.
- El acceso externo está limitado mediante las reglas del grupo de seguridad de AWS.

## 12. Conclusión

Se ha desplegado un servidor FTP con ProFTPD en AWS, conectado a una base de datos MariaDB remota para gestionar usuarios virtuales. Se han configurado el acceso anónimo, el modo pasivo, el aislamiento de usuarios y la protección FTPS mediante TLS.

Además, se han realizado pruebas de autenticación, permisos y comunicación entre los servidores.
