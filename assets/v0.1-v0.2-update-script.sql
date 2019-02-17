-- MySQL Workbench Synchronization
-- Generated: 2019-02-17 09:35
-- Model: New Model
-- Version: 1.0
-- Project: Name of the project
-- Author: vaibhav

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

ALTER SCHEMA `salondb`  DEFAULT CHARACTER SET utf8  DEFAULT COLLATE utf8_general_ci ;

ALTER TABLE `salondb`.`SalonService` 
DROP FOREIGN KEY `fk_SalonService_1`;

ALTER TABLE `salondb`.`Bill` 
DROP FOREIGN KEY `fk_Bill_1`;

ALTER TABLE `salondb`.`ShopInfo_has_ModuleInfo` 
DROP FOREIGN KEY `fk_ShopInfo_has_ModuleInfo_ModuleInfo1`;

ALTER TABLE `salondb`.`BillHasService` 
DROP FOREIGN KEY `fk_billHasService_1`,
DROP FOREIGN KEY `fk_billHasService_2`;

ALTER TABLE `salondb`.`ShopType` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ;

ALTER TABLE `salondb`.`ShopInfo` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ;

ALTER TABLE `salondb`.`SalonService` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ;

ALTER TABLE `salondb`.`Bill` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ,
ADD COLUMN `servingStaff` INT(11) NULL DEFAULT NULL AFTER `shopId`,
ADD INDEX `fk_Bill_3_idx` (`servingStaff` ASC) VISIBLE;
;

ALTER TABLE `salondb`.`CustomerInfo` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ;

ALTER TABLE `salondb`.`ModuleInfo` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ;

ALTER TABLE `salondb`.`ShopInfo_has_ModuleInfo` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ;

ALTER TABLE `salondb`.`BillHasService` 
CHARACTER SET = utf8 , COLLATE = utf8_general_ci ;

CREATE TABLE IF NOT EXISTS `salondb`.`StaffInfo` (
  `idStaffInfo` INT(11) NOT NULL,
  `firstName` VARCHAR(45) NULL DEFAULT NULL,
  `lastName` VARCHAR(45) NULL DEFAULT NULL,
  `mobile` VARCHAR(45) NULL DEFAULT NULL,
  `email` VARCHAR(45) NULL DEFAULT NULL,
  `role` INT(11) NULL DEFAULT NULL,
  `dob` DATE NULL DEFAULT NULL,
  `shopId` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY (`idStaffInfo`),
  INDEX `fk_StaffInfo_1_idx` (`role` ASC) VISIBLE,
  INDEX `fk_StaffInfo_2_idx` (`shopId` ASC) VISIBLE,
  CONSTRAINT `fk_StaffInfo_1`
    FOREIGN KEY (`role`)
    REFERENCES `salondb`.`Role` (`idRole`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `fk_StaffInfo_2`
    FOREIGN KEY (`shopId`)
    REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `salondb`.`Role` (
  `idRole` INT(11) NOT NULL,
  `role` VARCHAR(45) NULL DEFAULT NULL,
  `description` VARCHAR(45) NULL DEFAULT NULL,
  PRIMARY KEY (`idRole`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `salondb`.`Campaign` (
  `idCampaign` INT(11) NOT NULL,
  `title` VARCHAR(45) NULL DEFAULT NULL,
  `description` VARCHAR(45) NULL DEFAULT NULL,
  `startDate` DATE NULL DEFAULT NULL,
  `endDate` DATE NULL DEFAULT NULL,
  `discountPer` DOUBLE NULL DEFAULT NULL,
  `shopId` INT(11) NULL DEFAULT NULL,
  `servingStaff` INT(11) NULL DEFAULT NULL,
  `campaignId` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY (`idCampaign`),
  INDEX `fk_Campaign_1_idx` (`shopId` ASC) VISIBLE,
  CONSTRAINT `fk_Campaign_1`
    FOREIGN KEY (`shopId`)
    REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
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


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
