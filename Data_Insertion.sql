CREATE TABLE Accounts(
	AccountId INT IDENTITY PRIMARY KEY,
	Name VARCHAR(50),
	Balance INT
);

INSERT INTO Accounts (Name, Balance)
Values
	('Dinessh', 1000),
	('Dilshad', 5000);