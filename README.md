# Servidor FTP con ProFTPD, MariaDB y FTPS en AWS

## Descripción

Proyecto de instalación y configuración de un servidor FTP utilizando **ProFTPD** en una instancia EC2 de AWS y **MariaDB** en una segunda instancia.

La autenticación se realiza mediante usuarios virtuales almacenados en una base de datos remota.

## Características principales

- Servidor FTP desplegado en AWS EC2.
- Autenticación de usuarios mediante MariaDB.
- Usuarios virtuales almacenados en una base de datos.
- Acceso anónimo de solo lectura.
- Modo pasivo configurado.
- Aislamiento de usuarios en sus directorios personales.
- Conexiones protegidas mediante FTPS y TLS.
- Captura y análisis del tráfico entre servidores.

## Infraestructura

| Máquina | Servicio | IP privada |
|---|---|---|
| Servidor FTP | ProFTPD | 172.31.37.207 |
| Servidor de base de datos | MariaDB | 172.31.47.72 |

Las direcciones corresponden al entorno de prácticas y pueden cambiar si se recrean las instancias.

## Estructura del repositorio

```text
proftpd-mysql-aws/
├── README.md
├── documentacion/
│   ├── instalacion.md
│   └── pruebas.md
├── configuracion/
│   ├── proftpd.conf.example
│   ├── sql.conf.example
│   └── tls.conf.example
└── sql/
    ├── crear_tabla.sql
    └── insertar_usuario_ejemplo.sql
```

## Documentación

- [Instalación y configuración](documentacion/instalacion.md)
- [Comprobaciones y pruebas](documentacion/pruebas.md)

## Configuración

Los archivos de la carpeta `configuracion` son ejemplos de los archivos utilizados en el servidor.

Los valores sensibles, como las contraseñas, deben sustituirse por los correspondientes en el entorno real.

## Base de datos

La carpeta `sql` contiene los scripts necesarios para crear la estructura de la base de datos y un ejemplo de inserción de un usuario virtual.

## Seguridad

No se incluyen en este repositorio:

- Contraseñas reales.
- Claves privadas SSH.
- Claves privadas de los certificados TLS.
- Archivos de configuración con credenciales reales.

## Estado de las pruebas

Se han realizado comprobaciones del servicio ProFTPD, de la conexión con MariaDB, de la autenticación de usuarios y del acceso anónimo.

La prueba de conexión FTPS desde una red externa quedó pendiente debido a las restricciones de acceso del grupo de seguridad de AWS.

## Autor

Proyecto realizado como práctica del ciclo formativo de Administración de Sistemas Informáticos en Red (ASIR) de Carlos Javier Casañy Molina.
