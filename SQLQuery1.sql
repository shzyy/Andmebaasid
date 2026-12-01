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




CREATE TABLE Kohad(
KohtId int Primary key Not Null,
Film nvarchar(30),
Saal int,
Kogus int
);

CREATE TABLE Piletid(
PiletId int Primary key Not Null,
Film nvarchar(30),
Hind decimal(10,2),
Kogus int CHECK (Kogus <= 50)
);

INSERT INTO Kohad(KohtId, Film, Saal, Kogus)
VALUES (1, 'Avatar', 1, 40),
(2, 'Titanic', 2, 30),
(3, 'Cars', 3, 20);

INSERT INTO Piletid(PiletId, Film, Hind, Kogus)
VALUES (1, 'Avatar', 10, 10),
(2, 'Titanic', 8, 20),
(3, 'Cars', 7, 30);

SELECT * FROM Kohad
SELECT * FROM Piletid

CREATE PROCEDURE spPiletid
AS
BEGIN
BEGIN TRY 
BEGIN TRANSACTION;

UPDATE Kohad SET Kogus = Kogus - 5
WHERE KohtId = 1;

UPDATE Piletid SET Kogus = Kogus +5
WHERE PiletId = 1;

COMMIT TRANSACTION;
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION;
SELECT ERROR_MESSAGE();
END CATCH
END;
GO

SELECT * FROM Kohad
SELECT * FROM Piletid
EXEC spPiletid
SELECT * FROM Kohad
SELECT * FROM Piletid

ALTER PROCEDURE spPIletid
AS
BEGIN
BEGIN TRY 
BEGIN TRANSACTION;

UPDATE Kohad SET Kogus = Kogus - 40
WHERE KohtId = 1;

UPDATE Piletid SET Kogus = Kogus + 40
WHERE PiletId = 1;

COMMIT TRANSACTION;
END TRY
BEGIN CATCH 
ROLLBACK TRANSACTION;
SELECT ERROR_MESSAGE();
END CATCH
END;

SELECT * FROM Kohad
SELECT * FROM Piletid
EXEC spPIletid
SELECT * FROM Kohad
SELECT * FROM Piletid


UPDATE Kohad SET Kogus = Kogus - 40
WHERE KohtId = 1;
UPDATE Piletid SET Kogus = Kogus + 40
WHERE PiletId = 1;

SELECT * FROM Kohad
SELECT * FROM Piletid

