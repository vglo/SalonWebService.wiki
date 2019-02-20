-- MySQL Workbench Synchronization
-- Generated: 2019-02-20 22:20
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

ALTER TABLE `salondb`.`Campaign` 
DROP FOREIGN KEY `fk_Campaign_1`;

ALTER TABLE `salondb`.`Bill` 
ADD COLUMN `paymentType` INT(11) NULL DEFAULT NULL AFTER `servingStaff`,
ADD INDEX `fk_Bill_4_idx` (`paymentType` ASC) VISIBLE;
;

CREATE TABLE IF NOT EXISTS `salondb`.`Appointment` (
  `idAppointment` INT(11) NOT NULL,
  `shopId` INT(11) NULL DEFAULT NULL,
  `custId` INT(11) NULL DEFAULT NULL,
  `date` DATE NULL DEFAULT NULL,
  `time` VARCHAR(45) NULL DEFAULT NULL,
  PRIMARY KEY (`idAppointment`),
  INDEX `fk_Appointment_1_idx` (`shopId` ASC) VISIBLE,
  INDEX `fk_Appointment_2_idx` (`custId` ASC) VISIBLE,
  CONSTRAINT `fk_Appointment_1`
    FOREIGN KEY (`shopId`)
    REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Appointment_2`
    FOREIGN KEY (`custId`)
    REFERENCES `salondb`.`CustomerInfo` (`idCustomerInfo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8;

CREATE TABLE IF NOT EXISTS `salondb`.`PaymentType` (
  `idPaymentType` INT(11) NOT NULL,
  `type` VARCHAR(45) NULL DEFAULT NULL,
  `shopId` INT(11) NULL DEFAULT NULL,
  `integrationKey` VARCHAR(45) NULL DEFAULT NULL,
  PRIMARY KEY (`idPaymentType`))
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
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_Bill_4`
  FOREIGN KEY (`paymentType`)
  REFERENCES `salondb`.`PaymentType` (`idPaymentType`)
  ON DELETE CASCADE
  ON UPDATE CASCADE;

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
