CREATE DATABASE IF NOT EXISTS DBJDPDWESProyectoTema5;
USE DBJDPDWESProyectoTema5;

--creacion de tabla de usuarios
CREATE TABLE IF NOT EXISTS T01_Usuario (
    T01_CodUsuario VARCHAR(8) PRIMARY KEY,
    T01_Password VARCHAR(255),
    T01_DescUsuario VARCHAR(255),
    T01_NumConexiones int default 0,
    T01_FechaHoraUltimaConexion datetime default NULL,
    T01_Perfil enum ('admin','usuario') default 'usuario')engine=InnoDB;

-- creacion usuario    
CREATE USER 'userJDPDWESProyectoTema5'@'%' IDENTIFIED BY 'paso';
GRANT ALL ON DBJDPDWESProyectoTema5.* to 'userJDPDWESProyectoTema5'@'%';