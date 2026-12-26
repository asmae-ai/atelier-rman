# Atelier 1 : sauvegarde et restauration avec RMAN

Sauvegarder une base Oracle, simuler la perte d'un datafile, puis la récupérer.

**Environnement :** Oracle AI Database 26ai Free sous Docker, CDB `FREE`, PDB `FREEPDB1`, mode ARCHIVELOG, FRA de 5 Go, rétention de 7 jours.

## Répartition de la présentation

| Partie | Dossier | Intervenant |
|---|---|---|
| 1. Pannes et fichiers Oracle | `1_concepts` | Asmae Merabti |
| 2. Configuration | `2_configuration` | Abdoul Rachid Ousseini Hima |
| 3. Sauvegardes incrémentales | `3_sauvegarde` | Meryem Naciri |
| 4. Simulation de panne | `4_panne` | Fatima Zohra Ouardi |
| 5. Restauration et récupération | `5_recuperation` | Ismael Ahmed Boube |

## Exécution

- Fichiers `.sql` : `docker exec -it oracle-rman sqlplus / as sysdba`
- Fichiers `.rman` : `docker exec -it oracle-rman rman target /`

Suivre les dossiers dans l'ordre, de 0 à 5. La partie 4 supprime un fichier : **base de test uniquement**.
