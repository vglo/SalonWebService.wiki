-- MySQL Workbench Synchronization
-- Generated: 2019-03-07 11:21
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
DROP FOREIGN KEY `fk_CustomerInfo_1`,
DROP FOREIGN KEY `fk_CustomerInfo_UserCredentials1`;

ALTER TABLE `salondb`.`ShopInfo_has_ModuleInfo` 
DROP FOREIGN KEY `fk_ShopInfo_has_ModuleInfo_ModuleInfo1`;

ALTER TABLE `salondb`.`BillHasService` 
DROP FOREIGN KEY `fk_billHasService_1`;

ALTER TABLE `salondb`.`StaffInfo` 
DROP FOREIGN KEY `fk_StaffInfo_UserCredentials1`;

ALTER TABLE `salondb`.`Campaign` 
DROP FOREIGN KEY `fk_Campaign_1`;

ALTER TABLE `salondb`.`Appointment` 
DROP FOREIGN KEY `fk_Appointment_1`,
DROP FOREIGN KEY `fk_Appointment_2`;

ALTER TABLE `salondb`.`StaffInfo_has_Role` 
DROP FOREIGN KEY `fk_StaffInfo_has_Role_Role1`;

ALTER TABLE `salondb`.`Bill` 
DROP COLUMN `servingStaff`,
ADD COLUMN `billType` VARCHAR(45) NULL DEFAULT NULL AFTER `paymentType`,
DROP INDEX `fk_Bill_3_idx` ;
;

ALTER TABLE `salondb`.`BillHasService` 
ADD COLUMN `staffInfo` INT(11) NOT NULL AFTER `name`,
ADD COLUMN `shopId` INT(11) NOT NULL AFTER `staffInfo`,
DROP PRIMARY KEY,
ADD PRIMARY KEY (`idBillHasService`, `staffInfo`, `shopId`),
ADD INDEX `fk_BillHasService_StaffInfo1_idx` (`staffInfo` ASC) VISIBLE,
ADD INDEX `fk_BillHasService_ShopInfo1_idx` (`shopId` ASC) VISIBLE;
;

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
  ON UPDATE CASCADE;

ALTER TABLE `salondb`.`CustomerInfo` 
ADD CONSTRAINT `fk_CustomerInfo_1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_CustomerInfo_UserCredentials1`
  FOREIGN KEY (`userCredentials`)
  REFERENCES `salondb`.`UserCredentials` (`idUserCredentials`)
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
ADD CONSTRAINT `fk_BillHasService_StaffInfo1`
  FOREIGN KEY (`staffInfo`)
  REFERENCES `salondb`.`StaffInfo` (`idStaffInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_BillHasService_ShopInfo1`
  FOREIGN KEY (`shopId`)
  REFERENCES `salondb`.`ShopInfo` (`idShopInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;

ALTER TABLE `salondb`.`StaffInfo` 
ADD CONSTRAINT `fk_StaffInfo_UserCredentials1`
  FOREIGN KEY (`userCredentials`)
  REFERENCES `salondb`.`UserCredentials` (`idUserCredentials`)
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

ALTER TABLE `salondb`.`StaffInfo_has_Role` 
DROP FOREIGN KEY `fk_StaffInfo_has_Role_StaffInfo1`;

ALTER TABLE `salondb`.`StaffInfo_has_Role` ADD CONSTRAINT `fk_StaffInfo_has_Role_StaffInfo1`
  FOREIGN KEY (`StaffInfo_idStaffInfo`)
  REFERENCES `salondb`.`StaffInfo` (`idStaffInfo`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION,
ADD CONSTRAINT `fk_StaffInfo_has_Role_Role1`
  FOREIGN KEY (`Role_idRole`)
  REFERENCES `salondb`.`Role` (`idRole`)
  ON DELETE NO ACTION
  ON UPDATE NO ACTION;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
