CREATE Procedure SendingMoney
	@FromAccountId INT,
	@ToAccountId INT,
	@Amount INT
AS
BEGIN
	BEGIN TRY
		BEGIN TRANSACTION
			IF NOT EXISTS (SELECT 1 FROM Accounts WHERE AccountId = @FromAccountId or AccountID = @ToAccountId )
			BEGIN
				THROW 50001,'Account does not exists',1;
				RETURN;
			END

		UPDATE Accounts SET Balance = Balance + @Amount WHERE AccountId = @ToAccountId;
		UPDATE Accounts SET Balance = Balance - @Amount WHERE AccountId = @FromAccountId;

		IF EXISTS (SELECT Balance FROM Accounts WHERE Balance < 0)
		BEGIN
			RAISERROR ('Balance Cannot be less than 0', 10, 1);
		END
		COMMIT;
		
		PRINT ('Amount Transfered successfully');
	END TRY

	
	BEGIN CATCH
		IF XACT_STATE() <> 0
		BEGIN
			ROLLBACK;
		END
	END CATCH
END;
				



		