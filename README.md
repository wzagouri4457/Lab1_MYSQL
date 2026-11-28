# Lab 1 : Mise en place et découverte de MySQL

## Objectif

Ce lab consiste à :

- Installer et configurer un serveur MySQL sur la machine locale.
- Sécuriser l'installation initiale du serveur de base de données.
- Se connecter à l'interface en ligne de commande (CLI) de MySQL.
- Créer, modifier et interroger des bases de données et des tables.
- Comprendre les concepts fondamentaux du modèle relationnel.

Le tout est réalisé sur une machine locale afin de vérifier que
l'environnement de développement est propre.

## Environnement

- SGBD : MySQL 8.0
- Système : Windows

## Contenu du dépôt

-le fichier "TP_MYSQL.sql": Regroupe toutes les commandes SQL utilisées dans le lab .
-le fichier "testdb_dump.sql" : Sauvegarde générée avec mysqldump.
-les deux fichiers "capture1_lab1.PNG","capture2_lab1.PNG" : Captures d'écran de l'exécution .

## Étapes réalisées
1. Installation et configuration du serveur MySQL.
2. Sécurisation de l'installation initiale.
3. Connexion à la CLI MySQL :
4. mysql -u root -p

  4-1.Création, modification et interrogation la bases de données"testdb" et ses tables.
  4-2.Sauvegarde de la base avec "mysqldump" :
     mysqldump -u root -p nom_base > utilisateur_dump.sql.


