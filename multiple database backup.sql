ALTER PROCEDURE [dbo].[P_BACKUP_DATABASE]
AS
BEGIN

DECLARE @name VARCHAR(50) -- database name  
DECLARE @path VARCHAR(256) -- path for backup files  
DECLARE @fileName VARCHAR(256) -- filename for backup  
DECLARE @fileDate VARCHAR(20) -- used for file name
DECLARE @DATE VARCHAR(20)

-- specify database backup directory
SET @path = 'D:\25 SERVER MISSING DATABASE\'  

-- specify filename format
SELECT @fileDate =  CONVERT(VARCHAR(20),GETDATE(),112) 
SELECT @DATE =  CONVERT(VARCHAR(20),GETDATE()-1,112) 
 
DECLARE db_cursor CURSOR FOR  
SELECT name 
FROM master.dbo.sysdatabases 
WHERE name NOT IN ('master','model','msdb','tempdb','AE_TRAVRAYS_APPS_LIVE_Latest','Riya_sales_20170418')  -- exclude these databases
AND NAME NOT LIKE '%'+@DATE+'%'
 
OPEN db_cursor   
FETCH NEXT FROM db_cursor INTO @name   

WHILE @@FETCH_STATUS = 0   
BEGIN   
       SET @fileName = @path + @name + '_' + @fileDate + '.BAK'  
       BACKUP DATABASE @name TO DISK = @fileName  WITH COMPRESSION

       FETCH NEXT FROM db_cursor INTO @name   
END   

CLOSE db_cursor   
DEALLOCATE db_cursor

END







--EXEC P_SAMPLE_MULTIPLE_BACKUP1_1 'BANK,RIYA_INVOICE','G:\DB_BACKUP\TEST\'


ALTER PROCEDURE [dbo].[P_SAMPLE_MULTIPLE_BACKUP1_2]
 @DBName VARCHAR(128),
 @BackupPath VARCHAR(256)

 AS
 BEGIN
 CREATE TABLE #T1 (DBNAME VARCHAR(200))
 DECLARE @D2 INT,
 @SQ VARCHAR(200),
 @DB1Name VARCHAR(200)

 SET @DB1Name = @DBName
      SET @D2 = CHARINDEX(',', @DB1Name)
	  WHILE (@D2!= 0)
      BEGIN
      SET @SQ =  SUBSTRING (@DB1Name,1,@D2-1)   
	PRINT @SQ
	INSERT INTO #T1 VALUES(@SQ)
	 SET @DB1Name=SUBSTRING(@DB1Name,@D2+1,LEN(@DB1Name))
	-- PRINT @DB1Name
	  SET @D2 = CHARINDEX(',', @DB1Name)
      END 
   PRINT  @DB1Name
   INSERT INTO #T1 VALUES(@DB1Name)
	
DECLARE @E_COUNT INT, 
@S_CNT INT=1, 
@FileName VARCHAR(256),
@DBNAME1 VARCHAR(256),
@SQL NVARCHAR(MAX)


SELECT DBNAME,ROW_NUMBER() OVER(ORDER BY (SELECT NULL)) AS ID INTO #T2 FROM #T1

SET @S_CNT=1
SELECT @E_COUNT=MAX(ID) FROM #T2

WHILE(@S_CNT<=@E_COUNT)

BEGIN

    SET @DBNAME1=(SELECT DBNAME FROM #T2 WHERE ID=@S_CNT)

    SET @FileName = @BackupPath + @DBName1 + '_' +  CONVERT(VARCHAR, GETDATE(), 112) + '.bak';
    SET @SQL = 'BACKUP DATABASE [' + @DBName1 + '] TO DISK = ''' + @FileName + ''' WITH COMPRESSION, STATS = 10';

    EXEC (@SQL)
    PRINT 'Backed up database: ' + @DBName1;

	SET @S_CNT=@S_CNT+1

	 
END

END

