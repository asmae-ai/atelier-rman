-- A executer une seule fois. SQL*Plus demande le mot de passe de l'utilisateur demo.
HOST mkdir -p /opt/oracle/oradata/fra
ALTER SYSTEM SET db_recovery_file_dest_size=5G;
ALTER SYSTEM SET db_recovery_file_dest='/opt/oracle/oradata/fra';
ALTER SESSION SET CONTAINER = FREEPDB1;
CREATE TABLESPACE tbs_demo DATAFILE '/opt/oracle/oradata/FREE/FREEPDB1/demo01.dbf' SIZE 20M;
CREATE USER demo IDENTIFIED BY "&mot_de_passe" QUOTA UNLIMITED ON tbs_demo;
CREATE TABLE demo.etudiants (id NUMBER, nom VARCHAR2(50)) TABLESPACE tbs_demo;
INSERT INTO demo.etudiants VALUES (1, 'Avant sauvegarde');
COMMIT;
