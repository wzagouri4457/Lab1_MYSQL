CREATE DATABASE testdb 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;
USE testdb;
SHOW DATABASES;
CREATE TABLE utilisateur (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  nom   VARCHAR(50) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;
INSERT INTO utilisateur (nom, email) VALUES 
('Alice Dupont', 'alice@example.com'),
('Bob Martin', 'bob@example.com'),
('Charlie Leroy', 'charlie@test.org');
SELECT * FROM utilisateur;
SELECT nom, email
FROM utilisateur
WHERE email LIKE '%@example.com';
SELECT COUNT(*) AS total_utilisateurs
FROM utilisateur;
SELECT nom, email
FROM utilisateur
ORDER BY nom ASC;
SELECT nom, email
FROM utilisateur
ORDER BY id DESC
LIMIT 2;
SELECT * FROM utilisateur;
START TRANSACTION;
DELETE FROM utilisateur WHERE nom = 'Alice Dupont';
-- Si vous changez d'avis :
ROLLBACK;
-- Si vous êtes sûr :
COMMIT;
CREATE INDEX idx_email ON utilisateur(email);
SHOW INDEX FROM utilisateur;
EXPLAIN SELECT * FROM utilisateur WHERE email =
 'alice@example.com';
 DROP INDEX idx_email ON utilisateur;
 SHOW PROCESSLIST;
SHOW STATUS LIKE 'Threads_connected';
SHOW VARIABLES LIKE 'max_connections';
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'SecurePassword123!';
  GRANT SELECT, INSERT, UPDATE, DELETE ON testdb.* TO 'app_user'@'localhost';
  FLUSH PRIVILEGES;
  SHOW GRANTS FOR 'app_user'@'localhost';
  DROP USER 'app_user'@'localhost';
 DROP TABLE utilisateur;
 DROP DATABASE testdb;

 