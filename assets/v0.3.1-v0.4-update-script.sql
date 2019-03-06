-- MySQL Workbench Synchronization
-- Generated: 2019-03-06 15:52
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

ALTER TABLE `salondb`.`CustomerInfo` 
DROP FOREIGN KEY `fk_CustomerInfo_1`;

ALTER TABLE `salondb`.`ShopInfo_has_ModuleInfo` 
DROP FOREIGN KEY `fk_ShopInfo_has_ModuleInfo_ModuleInfo1`;

ALTER TABLE `salondb`.`BillHasService` 
DROP FOREIGN KEY `fk_billHasService_1`,
DROP FOREIGN KEY `fk_billHasService_2`;

ALTER TABLE `salondb`.`StaffInfo` 
DROP FOREIGN KEY `fk_StaffInfo_1`;

ALTER TABLE `salondb`.`Campaign` 
DROP FOREIGN KEY `fk_Campaign_1`;

ALTER TABLE `salondb`.`Appointment` 
DROP FOREIGN KEY `fk_Appointment_1`,
DROP FOREIGN KEY `fk_Appointment_2`;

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
CHANGE COLUMN `firstName` `firstName` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `lastName` `lastName` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `mobile` `mobile` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `email` `email` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `address` `address` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`ModuleInfo` 
CHANGE COLUMN `name` `name` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`BillHasService` 
DROP COLUMN `idSalonService`,
ADD COLUMN `price` DOUBLE NULL DEFAULT NULL AFTER `idBillHasService`,
ADD COLUMN `amount` DOUBLE NULL DEFAULT NULL AFTER `price`,
ADD COLUMN `name` VARCHAR(45) NULL DEFAULT NULL AFTER `amount`,
DROP INDEX `fk_billHasService_2_idx` ;
;

ALTER TABLE `salondb`.`StaffInfo` 
DROP COLUMN `role`,
CHANGE COLUMN `firstName` `firstName` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `lastName` `lastName` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `mobile` `mobile` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `email` `email` VARCHAR(45) NULL DEFAULT NULL ,
DROP INDEX `fk_StaffInfo_1_idx` ;
;

ALTER TABLE `salondb`.`Role` 
CHANGE COLUMN `role` `role` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `description` `description` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`Campaign` 
CHANGE COLUMN `title` `title` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `description` `description` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`Appointment` 
CHANGE COLUMN `time` `time` VARCHAR(45) NULL DEFAULT NULL ;

ALTER TABLE `salondb`.`PaymentType` 
CHANGE COLUMN `type` `type` VARCHAR(45) NULL DEFAULT NULL ,
CHANGE COLUMN `integrationKey` `integrationKey` VARCHAR(45) NULL DEFAULT NULL ;

CREATE TABLE IF NOT EXISTS `salondb`.`StaffInfo_has_Role` (
  `StaffInfo_idStaffInfo` INT(11) NOT NULL,
  `Role_idRole` INT(11) NOT NULL,
  PRIMARY KEY (`StaffInfo_idStaffInfo`, `Role_idRole`),
  INDEX `fk_StaffInfo_has_Role_Role1_idx` (`Role_idRole` ASC) VISIBLE,
  INDEX `fk_StaffInfo_has_Role_StaffInfo1_idx` (`StaffInfo_idStaffInfo` ASC) VISIBLE,
  CONSTRAINT `fk_StaffInfo_has_Role_StaffInfo1`
    FOREIGN KEY (`StaffInfo_idStaffInfo`)
    REFERENCES `salondb`.`StaffInfo` (`idStaffInfo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_StaffInfo_has_Role_Role1`
    FOREIGN KEY (`Role_idRole`)
    REFERENCES `salondb`.`Role` (`idRole`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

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
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`Campaign` 
ADD CONSTRAINT `fk_Campaign_1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`Appointment` 
ADD CONSTRAINT `fk_Appointment_1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_Appointment_2`
  FOREIGN KEY (`custId`)
  REFERENCES `salondb`.`CustomerInfo` (`idCustomerInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
