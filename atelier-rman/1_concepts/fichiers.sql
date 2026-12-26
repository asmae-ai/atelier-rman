SELECT name FROM v$controlfile;
SELECT member FROM v$logfile;
ALTER SESSION SET CONTAINER = FREEPDB1;
SELECT file_name, tablespace_name FROM dba_data_files;
