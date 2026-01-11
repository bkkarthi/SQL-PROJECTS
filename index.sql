
--HRMS USER NAME
--karthick@shreyastechsolutions.in
--PASSWORD
--karthick





CREATE TABLE Customers1 (
    CustomerID INT PRIMARY KEY,           -- Clustered Index
    FirstName NVARCHAR(40),
    LastName NVARCHAR(50),
    Email NVARCHAR(100),
    City NVARCHAR(2000),
    LastOrderDate DATE
);

create  index index_city_email  on Customers1(City,Email)
INSERT INTO Customers1 (CustomerID, FirstName, LastName, Email, City, LastOrderDate)
VALUES 
(105, 'John', 'Doe', 'john.doe@email.com', 'New York', '2023-10-25'),
(101, 'Jane', 'Smith', 'jane.smith@email.com', 'Los Angeles', '2023-11-01'),
(103, 'Alice', 'Johnson', 'alice.j@email.com', 'New York', '2023-09-15'),
(102, 'Bob', 'Williams', 'bob.w@email.com', 'Chicago', '2023-10-10'),
(104, 'Charlie', 'Brown', 'charlie@email.com', 'Los Angeles', '2023-11-05');

--select * from customers1(nolock) where City='New York' and Email='john.doe@email.com'

--EXEC sp_helpindex 'Customers1';

--drop table Customers1
--Warning! The maximum key length for a nonclustered index is 1700 bytes. The index 'index_city_email' has maximum length of 4200 bytes. For some combination of large values, the insert/update operation will fail.

index_id 

 unique identifier assigned to every index on a specific table

0 = HEAP
1 = Clustered Index
2 or higher = Non-Clustered Index


select * from sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, NULL)

database_id: The ID of your database. DB_ID() gets the ID for the current database.

object_id: The ID of a specific table. NULL means "all tables".

index_id: The ID of a specific index. NULL means "all indexes".

partition_number: The partition number. NULL means "all partitions". (Often just use NULL).

mode: The scan level. 'LIMITED' is fastest, 'SAMPLED' is a sample, 'DETAILED' is slow but thorough. For a quick overview, use 'LIMITED'.


FRAGMENTAION FOR THE DATABASE
SELECT
    t2.name AS TableName,
    t3.name AS IndexName,
    t1.object_id,
    t1.index_id,
    t1.index_type_desc,
    t1.alloc_unit_type_desc,
    t1.avg_fragmentation_in_percent,
    t1.page_count,
    t1.avg_page_space_used_in_percent
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, NULL) AS t1
LEFT JOIN sys.tables AS t2
    ON t1.object_id = t2.object_id
LEFT JOIN sys.indexes AS t3
    ON t1.object_id = t3.object_id
    AND t1.index_id = t3.index_id
WHERE t2.name IS NOT NULL 
ORDER BY t1.avg_fragmentation_in_percent DESC;


TABLE FOR NO INDEX
SELECT
    t2.name AS TableName,
    t3.name AS IndexName,
    t1.object_id,
    t1.index_id,
    t1.index_type_desc,
    t1.alloc_unit_type_desc,
    t1.avg_fragmentation_in_percent,
    t1.page_count,
    t1.avg_page_space_used_in_percent,
	T4.user_seeks,T4.user_scans
FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, NULL) AS t1
LEFT JOIN sys.tables AS t2
    ON t1.object_id = t2.object_id
LEFT JOIN sys.indexes AS t3
    ON t1.object_id = t3.object_id
    AND t1.index_id = t3.index_id
LEFT JOIN sys.dm_db_index_usage_stats AS T4
ON t3.object_id=t4.object_id
AND t4.index_id = t3.index_id
AND t1.database_id = T4.database_id 
WHERE t2.name IS NOT NULL 
AND t1.index_id=0
ORDER BY t1.avg_fragmentation_in_percent DESC;

ALTER INDEX [IX_YourIndexName] ON [dbo].[YourTableName] REORGANIZE;

ALTER INDEX [IX_YourIndexName] ON [dbo].[YourTableName] REBUILD;


ALTER INDEX [IX_YourIndexName] ON [dbo].[YourTableName] REBUILD WITH (ONLINE = ON);

topics in index 

reorganise
rebuilt
fragmentation
user seek
user scan
maintenance plan for rebuilt and reorganise


IN REBUILT AND REORGANISE FRAGMENTAION IS NOT COMPULSORY COME TO ZERO