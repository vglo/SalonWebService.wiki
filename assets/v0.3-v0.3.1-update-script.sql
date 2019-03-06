-- MySQL Workbench Synchronization
-- Generated: 2019-02-23 13:34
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

ALTER TABLE `salondb`.`Appointment` 
DROP FOREIGN KEY `fk_Appointment_1`,
DROP FOREIGN KEY `fk_Appointment_2`;

ALTER TABLE `salondb`.`ModuleInfo` 
CHANGE COLUMN `idModuleInfo` `idModuleInfo` INT(11) NOT NULL AUTO_INCREMENT ;

ALTER TABLE `salondb`.`BillHasService` 
CHANGE COLUMN `idBillHasService` `idBillHasService` INT(11) NOT NULL AUTO_INCREMENT ;

ALTER TABLE `salondb`.`StaffInfo` 
CHANGE COLUMN `idStaffInfo` `idStaffInfo` INT(11) NOT NULL AUTO_INCREMENT ;

ALTER TABLE `salondb`.`Role` 
CHANGE COLUMN `idRole` `idRole` INT(11) NOT NULL AUTO_INCREMENT ;

ALTER TABLE `salondb`.`Campaign` 
CHANGE COLUMN `idCampaign` `idCampaign` INT(11) NOT NULL AUTO_INCREMENT ;

ALTER TABLE `salondb`.`Appointment` 
CHANGE COLUMN `idAppointment` `idAppointment` INT(11) NOT NULL AUTO_INCREMENT ;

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
