CREATE DATABASE DemoApp
USE DemoApp

CREATE TABLE People
(
Id INT PRIMARY KEY,
[Name]  NVARCHAR (20),
[Surname] NVARCHAR(20),
PhoneNumber INT ,
Email NVARCHAR(20),
Age INT,
Gender NVARCHAR(10),
HasCitizenship BIT
)
 
CREATE TABLE Countries
(
Id INT PRIMARY KEY,
[NAME] NVARCHAR(20),
Area DECIMAL(10,2)
)

CREATE TABLE Cities
(
Id INT PRIMARY KEY,
[NAME] NVARCHAR(20),
Area DECIMAL(10,2)
)

CREATE VIEW PeopleCountryCity
AS
SELECT 
p.Id,
p.Name,
p.Surname,
c.Name AS CountryName,
ct.Name AS CityName
From People p
INNER JOIN Countries c ON p.CountriesId = c.Id
INNER JOIN Cities ct ON p.CitiesId = ct.Id;
ALTER TABLE People 
ADD CountryId INT,
CityId INT;
ALTER TABLE People 
ADD CONSTRAINT PeopleCities
FOREIGN KEY (CountryId) REFERENCES Countries (Id);

ALTER TABLE People 
ADD CONSRAINT PeopleCities
FOREIGN KEY (CityId) REFERENCES Cities(Id)

EXEC sp_rename 'People.CountryId', 'CountryId', 'COLUMN';
EXEC sp_rename 'People.CityId', 'CityId', 'Column';

SELECT 
p.Name, 
c.Name AS Countr,
ct.Name AS City
FROM People p
JOIN Countries c ON CountryId = c.Id
JOIN Cities ct ON p.CityId = ct.Id

SELECT * FROM Countries ORDER BY Area ASC;
SELECT * FROM Cities ORDER BY Name DESC;

SELECT COUNT (*) AS CountryCount
FROM Countries 
WHERE Area > 20000;

SELECT MAX(Area) AS MaxArea
FROM Countries
WHERE Name LIKE  'I%';

SELECT Name FROM Countries
UNION
SELECT Name FROM Cities;

SELECT 
ct.Name AS CityName,
COUNT (p.Id) AS PersonCount
FROM People p
INNER JOIN Cities ct ON p.CityId = ct.Id
GROUP BY ct.NAME

SELECT 
ct.Name AS CityName,
COUNT (p.Id) AS PersonCount
FROM People p
INNER JOIN Cities ct ON P.CityId = ct.Id
GROUP BY ct.NAME
HAVING COUNT(p.Id) > 50000;

 