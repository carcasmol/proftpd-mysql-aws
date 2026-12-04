# Comprobaciones y pruebas del servidor FTP

## 1. Comprobar el servicio ProFTPD

Para comprobar que el servidor está funcionando:

```bash
sudo systemctl status proftpd
```

Para validar la configuración:

```bash
sudo proftpd -t
```

## 2. Comprobar el firewall

Se pueden consultar las reglas de UFW con:

```bash
sudo ufw status
```

Los puertos necesarios son:

- 21/TCP: conexión FTP.
- 49152-65534/TCP: conexiones pasivas.
- 22/TCP: administración SSH.

## 3. Comprobar la conexión con MariaDB

Desde el servidor FTP se puede comprobar la conexión con la base de datos:

```bash
mariadb -h 172.31.47.72 -u proftpd -p ftpdb
```

El sistema solicita la contraseña del usuario de base de datos.

## 4. Comprobar los usuarios virtuales

Para consultar los usuarios registrados:

```sql
USE ftpdb;
SELECT userid, uid, gid, homedir, enabled FROM ftpusers;
```

## 5. Comprobar los registros del servidor

Para consultar el registro de ProFTPD:

```bash
sudo tail -n 50 /var/log/proftpd/proftpd.log
```

Para consultar el registro SQL:

```bash
sudo tail -n 50 /var/log/proftpd/sql.log
```

## 6. Comprobar el tráfico hacia MariaDB

En el servidor de base de datos se puede capturar el tráfico entre los dos servidores:

```bash
sudo tcpdump -i any -n -w /tmp/ftp_bd.pcap 'host 172.31.37.207 and port 3306'
```

El archivo generado puede analizarse posteriormente con Wireshark.

## 7. Resultado de las pruebas

Durante la práctica se comprobó el funcionamiento del servicio, la conexión con MariaDB, la autenticación del usuario virtual y el acceso anónimo de solo lectura.

También se comprobó que los usuarios virtuales quedan aislados en sus directorios.

La conexión FTPS desde la red del instituto quedó pendiente por las restricciones de acceso del grupo de seguridad de AWS. No se considera una prueba externa completada.
