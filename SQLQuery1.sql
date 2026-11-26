CREATE DATABASE TransHinUl;
USE TransHinUl;

CREATE TABLE MailingAddress(
AddressId int primary key identity(1,1) NOT NULL,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50)
);

CREATE TABLE PhysicalAddress(
AddressId int primary key identity(1,1) NOT NULL,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50)
);

INSERT INTO MailingAddress(EmployeeNumber,HouseNumber,StreetAddress,City,PostalCode)
Values(101, '#10', 'KingStreet', 'London', 'CR27DW');
INSERT INTO PhysicalAddress(EmployeeNumber,HouseNumber,StreetAddress,City,PostalCode)
Values(101, '#10', 'KingStreet', 'London', 'CR27DW');

select * from MailingAddress;
select * from PhysicalAddress;

Create Procedure spUpdateAddress
as
Begin
    Begin Try
        Begin Transaction
            Update MailingAddress set City = 'LONDON'
            where AddressId = 1 and EmployeeNumber = 101

            Update PhysicalAddress set City = 'LONDON'
            where AddressId = 1 and EmployeeNumber = 101
        Commit Transaction
    End Try
    Begin Catch
        Rollback Transaction
    End Catch
End

select * from MailingAddress;
select * from PhysicalAddress;
exec spUpdateAddress;
select * from MailingAddress;
select * from PhysicalAddress;

Alter Procedure spUpdateAddress
as
Begin
    Begin Try
        Begin Transaction
            Update MailingAddress set City = 'LONDON12'
            where AddressId = 1 and EmployeeNumber = 101

            Update PhysicalAddress set City = 'LONDON LONDON'
            where AddressId = 1 and EmployeeNumber = 101
        Commit Transaction
    End Try
    Begin Catch
        Rollback Transaction
    End Catch
End

select * from MailingAddress;
select * from PhysicalAddress;
exec spUpdateAddress;
select * from MailingAddress;
select * from PhysicalAddress;


Update MailingAddress set City = 'LONDON12'
            where AddressId = 1 and EmployeeNumber = 101;

Update PhysicalAddress set City = 'LONDON LONDON'
            where AddressId = 1 and EmployeeNumber = 101;

select * from MailingAddress;
select * from PhysicalAddress;



CREATE TABLE Arveldusarve(
KontoId int Primary key Not Null,
KliendiNr int,
Omanik nvarchar(30),
Saldo decimal(10,2) CHECK (saldo >= 0)
);

CREATE TABLE Hoiusarve(
KontoId int Primary key Not Null,
KliendiNr int,
Omanik nvarchar(30),
Saldo decimal(10,2) CHECK (saldo >= 0)
);

insert into Arveldusarve (KontoId, KliendiNr, Omanik, Saldo)
Values (1, 201, 'Mari Maasikas', 500.00 )

insert into Hoiusarve(KontoId, KliendiNr, Omanik, Saldo)
Values (1, 201, 'Mari Maasikas', 1000.00 )

SELECT * FROM Arveldusarve
SELECT * FROM Hoiusarve

CREATE PROCEDURE spUlekanne
AS
BEGIN 
BEGIN TRY 
BEGIN TRANSACTION;

UPDATE Arveldusarve SET saldo = saldo - 200 WHERE KliendiNr = 201;
UPDATE Hoiusarve SET saldo = saldo + 200 WHERE KliendiNr = 201;  

commit transaction;
END TRY

Begin catch
Rollback transaction;
end catch
END;
GO

SELECT * FROM Arveldusarve
SELECT * FROM Hoiusarve
exec spUlekanne
SELECT * FROM Arveldusarve
SELECT * FROM Hoiusarve

ALTER PROCEDURE spUlekanne
AS
BEGIN 
BEGIN TRY 
BEGIN TRANSACTION;

UPDATE Arveldusarve SET saldo = saldo - 1000 WHERE KliendiNr = 201;
UPDATE Hoiusarve SET saldo = saldo + 1000 WHERE KliendiNr = 201;  

commit transaction;
END TRY

Begin catch
Rollback transaction;
end catch
END;
GO

SELECT * FROM Arveldusarve
SELECT * FROM Hoiusarve
exec spUlekanne
SELECT * FROM Arveldusarve
SELECT * FROM Hoiusarve

UPDATE Arveldusarve SET saldo = saldo - 1000 WHERE KliendiNr = 201;
UPDATE Hoiusarve SET saldo = saldo + 1000 WHERE KliendiNr = 201;  
SELECT * FROM Arveldusarve
SELECT * FROM Hoiusarve