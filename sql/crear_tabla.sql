-- Base de datos para gestionar los usuarios virtuales de ProFTPD

CREATE DATABASE IF NOT EXISTS ftpdb;

USE ftpdb;

CREATE TABLE IF NOT EXISTS ftpusers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    userid VARCHAR(255) NOT NULL UNIQUE,
    passwd VARCHAR(255) NOT NULL,
    uid INT NOT NULL,
    gid INT NOT NULL,
    homedir VARCHAR(255) NOT NULL,
    shell VARCHAR(255) NOT NULL,
    enabled TINYINT(1) DEFAULT 1,
    login_count INT DEFAULT 0,
    last_login DATETIME DEFAULT NULL
);
