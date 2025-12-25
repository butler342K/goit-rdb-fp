-- 1
CREATE DATABASE pandemic;
USE pandemic;

-- 2
SELECT DISTINCT Code FROM infectious_cases;
SELECT DISTINCT Entity FROM infectious_cases WHERE Entity <> '' ORDER BY Entity;

CREATE TABLE code (
	id INT PRIMARY KEY ,
    name VARCHAR(100)
);

ALTER TABLE `code` 
CHANGE COLUMN `id` `id` INT(11) UNSIGNED NOT NULL AUTO_INCREMENT ,
ADD UNIQUE INDEX `id_UNIQUE` (`id` ASC) VISIBLE;
;

INSERT INTO code (name)  
	SELECT DISTINCT Code FROM infectious_cases  WHERE Code <> '' ORDER BY Code;
    
CREATE TABLE entity (
	id INT UNSIGNED PRIMARY KEY NOT NULL AUTO_INCREMENT,
    name VARCHAR(100)
);

INSERT INTO entity (name)  
	SELECT DISTINCT Entity FROM infectious_cases  WHERE Entity <> '' ORDER BY Entity;
    
	ALTER TABLE `pandemic`.`infectious_cases` 
		ADD COLUMN `code_id` INT UNSIGNED NULL AFTER `Number_cholera_cases`,
		ADD COLUMN `entiti_id` INT UNSIGNED NULL AFTER `code_id`;

ALTER TABLE `pandemic`.`infectious_cases` 
ADD INDEX `fk_idx_code_idx` (`code_id` ASC) VISIBLE,
ADD INDEX `fk_idx_entity_idx` (`entiti_id` ASC) VISIBLE;
;
ALTER TABLE `pandemic`.`infectious_cases` 
ADD CONSTRAINT `fk_idx_code`
  FOREIGN KEY (`code_id`)
  REFERENCES `pandemic`.`code` (`id`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_idx_entity`
  FOREIGN KEY (`entiti_id`)
  REFERENCES `pandemic`.`entity` (`id`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;
  
SET SQL_SAFE_UPDATES = 0;  

UPDATE infectious_cases ic 
INNER JOIN code ON ic.Code = code.name 
SET ic.code_id = code.id;

UPDATE infectious_cases ic 
INNER JOIN entity ON ic.Entity = entity.name 
SET ic.entiti_id = entity.id;

ALTER TABLE `pandemic`.`infectious_cases` 
DROP COLUMN `Code`,
DROP COLUMN `Entity`;

SELECT COUNT(*) FROM infectious_cases;
