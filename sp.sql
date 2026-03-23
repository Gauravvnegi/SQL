
ALTER PROCEDURE report 
    @country NVARCHAR(50) ='India'
AS
BEGIN 
        TRY Begin

            DECLARE @Totalcustomer INT, 
                    @AvgScore FLOAT;
            IF Exists(Select 1 from customer where scores is  null and country = @country)
            Begin
                select * from customer
                PRINT 'Update the scores: 0  of '+ @country
                Update customer
                set scores=NULL
                where scores is null and country =@country
            End

            ELSE
            Begin
            Print'No null found'
            End
            DECLARE @Totalcustomer INT, 
                    @AvgScore FLOAT;

            SELECT 
                @Totalcustomer = COUNT(*),
                1/0
                @AvgScore = AVG(scores)
            FROM customer
            WHERE country = @country;

            PRINT 'Country: ' + @country;
            PRINT 'Total Customers: ' + CAST(@Totalcustomer AS VARCHAR(10));
            PRINT 'Average Score: ' + CAST(@AvgScore AS VARCHAR(10));

    TRY END

    CATCH BEGIN
            PRINT 'An error occurred: ' + ERROR_MESSAGE();
            Print 'Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
            Print 'Error line: ' + CAST(ERROR_LINE() AS NVARCHAR);
            Print 'Error Procedure: ' + ERROR_PROCEDURE();
    CATCH END
END;


GO


exec report  