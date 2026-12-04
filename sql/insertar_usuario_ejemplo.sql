-- Ejemplo de inserción de un usuario virtual en ProFTPD
-- La contraseña debe estar cifrada con el formato configurado en ProFTPD.
-- Sustituir HASH_DE_CONTRASEÑA por un hash válido antes de ejecutarlo.

USE ftpdb;

INSERT INTO ftpusers (
    userid,
    passwd,
    uid,
    gid,
    homedir,
    shell,
    enabled,
    login_count
)
VALUES (
    'usuario_ejemplo',
    'HASH_DE_CONTRASEÑA',
    2002,
    2001,
    '/srv/ftp/usuario_ejemplo',
    '/bin/false',
    1,
    0
);
