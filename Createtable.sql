-- Создание таблиц
CREATE TABLE `Role` (
    `Id` INT AUTO_INCREMENT PRIMARY KEY,
    `Name` VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE `User` (
    `Id` INT AUTO_INCREMENT PRIMARY KEY,
    `RoleId` INT NOT NULL,
    `FullName` VARCHAR(150) NOT NULL,
    `Login` VARCHAR(100) NOT NULL UNIQUE,
    `Password` VARCHAR(50) NOT NULL,
    CONSTRAINT `FK_User_Role` FOREIGN KEY (`RoleId`) REFERENCES `Role`(`Id`) ON DELETE CASCADE
);

CREATE TABLE `PickupPoint` (
    `Id` INT PRIMARY KEY,
    `Address` VARCHAR(255) NOT NULL
);

CREATE TABLE `OrderStatus` (
    `Id` INT AUTO_INCREMENT PRIMARY KEY,
    `Name` VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE `Product` (
    `Sku` VARCHAR(50) PRIMARY KEY,
    `Title` VARCHAR(255) NOT NULL,
    `Unit` VARCHAR(20) NOT NULL,
    `Price` DECIMAL(10, 2) NOT NULL,
    `Supplier` VARCHAR(100) NOT NULL,
    `Manufacturer` VARCHAR(100) NOT NULL,
    `Category` VARCHAR(100) NOT NULL,
    `Discount` INT NOT NULL DEFAULT 0,
    `StockQuantity` INT NOT NULL DEFAULT 0,
    `Description` TEXT NULL,
    `Photo` VARCHAR(100) NULL
);

CREATE TABLE `Order` (
    `Id` INT PRIMARY KEY,
    `OrderDate` DATE NOT NULL,
    `DeliveryDate` DATE NOT NULL,
    `PickupPointId` INT NOT NULL,
    `ClientUserId` INT NULL,
    `ReceiptCode` INT NOT NULL,
    `StatusId` INT NOT NULL,
    CONSTRAINT `FK_Order_PickupPoint` FOREIGN KEY (`PickupPointId`) REFERENCES `PickupPoint`(`Id`),
    CONSTRAINT `FK_Order_User` FOREIGN KEY (`ClientUserId`) REFERENCES `User`(`Id`) ON DELETE SET NULL,
    CONSTRAINT `FK_Order_Status` FOREIGN KEY (`StatusId`) REFERENCES `OrderStatus`(`Id`)
);

CREATE TABLE `OrderProduct` (
    `OrderId` INT NOT NULL,
    `ProductSku` VARCHAR(50) NOT NULL,
    `Quantity` INT NOT NULL DEFAULT 1,
    PRIMARY KEY (`OrderId`, `ProductSku`),
    CONSTRAINT `FK_OrderProduct_Order` FOREIGN KEY (`OrderId`) REFERENCES `Order`(`Id`) ON DELETE CASCADE,
    CONSTRAINT `FK_OrderProduct_Product` FOREIGN KEY (`ProductSku`) REFERENCES `Product`(`Sku`) ON DELETE CASCADE
)

