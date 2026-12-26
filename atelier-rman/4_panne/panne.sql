-- BASE DE TEST UNIQUEMENT : ce script supprime un datafile.
ALTER SESSION SET CONTAINER = FREEPDB1;
INSERT INTO demo.etudiants VALUES (3, 'Apres niveau 1');
COMMIT;
SELECT * FROM demo.etudiants;
HOST rm /opt/oracle/oradata/FREE/FREEPDB1/demo01.dbf
ALTER TABLESPACE tbs_demo OFFLINE IMMEDIATE;
-- Une erreur ORA- est attendue ici
ALTER TABLESPACE tbs_demo ONLINE;
