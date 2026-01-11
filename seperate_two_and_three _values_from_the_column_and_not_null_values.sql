--SEPERATING THREE VALUES FROM COLUMNS?

SELECT [25] FROM  [cr_cache_l2b_sales_timewise](NOLOCK)
SELECT  FLAG ,[1]from cr_cache_l2b_sales_timewise

--seperate two  values from the column
select SUBSTRING(FLAG,1,CHARINDEX('|',FLAG)-1) AS FLAGSEGMENT,
       SUBSTRING(FLAG,CHARINDEX('|',FLAG)+1,LEN(FLAG)) AS SALESSEGMENT,
	   SUBSTRING([1],1,CHARINDEX('|',[1])-1) AS FLAGSEGMENT,
       SUBSTRING([1],CHARINDEX('|',[1])+1,LEN([1])) AS SALESSEGMENT
FROM cr_cache_l2b_sales_timewise


--seperate three  values from the column and also used temporary table to filter not null values
SELECT [25] FROM cr_cache_l2b_sales_timewise
SELECT
    SUBSTRING([25], 1, CHARINDEX('|', [25]) - 1) AS SALES,
    SUBSTRING([25], CHARINDEX('|', [25]) + 1, CHARINDEX('|', [25], CHARINDEX('|', [25]) + 1) - (CHARINDEX('|', [25]) + 1)) AS NET_AMOUNT,
    SUBSTRING([25], CHARINDEX('|', [25], CHARINDEX('|', [25]) + 1)+1 , LEN([25]))  AS GROSS_AMOUNT
	into #temp
 FROM cr_cache_l2b_sales_timewise 

select *  FROM #temp where sales is not null