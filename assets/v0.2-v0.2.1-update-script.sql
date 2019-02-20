-- MySQL Workbench Synchronization
-- Generated: 2019-02-19 14:18
-- Model: New Model
-- Version: 1.0
-- Project: Name of the project
-- Author: vaibhav

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

ALTER TABLE `salondb`.`SalonService` 
DROP FOREIGN KEY `fk_SalonService_1`;

ALTER TABLE `salondb`.`Bill` 
DROP FOREIGN KEY `fk_Bill_1`,
DROP FOREIGN KEY `fk_Bill_3`;

ALTER TABLE `salondb`.`ShopInfo_has_ModuleInfo` 
DROP FOREIGN KEY `fk_ShopInfo_has_ModuleInfo_ModuleInfo1`;

ALTER TABLE `salondb`.`BillHasService` 
DROP FOREIGN KEY `fk_billHasService_1`,
DROP FOREIGN KEY `fk_billHasService_2`;

ALTER TABLE `salondb`.`Campaign` 
DROP FOREIGN KEY `fk_Campaign_1`;

ALTER TABLE `salondb`.`ShopType` 
CHANGE COLUMN `type` `type` VARCHAR(255) NULL DEFAULT NULL ,
CHANGE COLUMN `description` `description` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`ShopInfo` 
CHANGE COLUMN `name` `name` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `address` `address` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `phone1` `phone1` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `phone2` `phone2` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`SalonService` 
CHANGE COLUMN `name` `name` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`Bill` 
CHANGE COLUMN `billNo` `billNo` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `time` `time` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`CustomerInfo` 
ADD COLUMN `shopId` INT(11) NULL DEFAULT NULL AFTER `dob`,
CHANGE COLUMN `firstName` `firstName` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `lastName` `lastName` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `mobile` `mobile` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `email` `email` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `address` `address` VARCHAR(45) NULL DEFAULT NULL ,
ADD INDEX `fk_CustomerInfo_1_idx` (`shopId` ASC) VISIBLE;
;

ALTER TABLE `salondb`.`ModuleInfo` 
CHANGE COLUMN `name` `name` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`SalonService` 
ADD CONSTRAINT `fk_SalonService_1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`Bill` 
ADD CONSTRAINT `fk_Bill_1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE CASCADE,
ADD CONSTRAINT `fk_Bill_3`
  FOREIGN KEY (`servingStaff`)
  REFERENCES `salondb`.`StaffInfo` (`idStaffInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`CustomerInfo` 
ADD CONSTRAINT `fk_CustomerInfo_1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`ShopInfo_has_ModuleInfo` 
DROP FOREIGN KEY `fk_ShopInfo_has_ModuleInfo_ShopInfo1`;

ALTER TABLE `salondb`.`ShopInfo_has_ModuleInfo` ADD CONSTRAINT `fk_ShopInfo_has_ModuleInfo_ShopInfo1`
  FOREIGN KEY (`idShopInfo`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_ShopInfo_has_ModuleInfo_ModuleInfo1`
  FOREIGN KEY (`idModuleInfo`)
  REFERENCES `salondb`.`ModuleInfo` (`idModuleInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`BillHasService` 
ADD CONSTRAINT `fk_billHasService_1`
  FOREIGN KEY (`idBill`)
  REFERENCES `salondb`.`Bill` (`idBill`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_billHasService_2`
  FOREIGN KEY (`idSalonService`)
  REFERENCES `salondb`.`SalonService` (`idSalonService`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`Campaign` 
ADD CONSTRAINT `fk_Campaign_1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
