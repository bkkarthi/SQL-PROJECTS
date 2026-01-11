-- SEPERATING REQUIRED XML VALUES IN ONE TABLE?

 SELECT
    CCR_CREDENTIALS.value('(//CREDENTIALS//LoginUsername)[1]', 'nvarchar(MAX)') AS LoginUsername ,
    CCR_CREDENTIALS.value('(//CREDENTIALS//LoginPassword)[1]', 'nvarchar(MAx)') AS LoginPassword
	into #hen
FROM
    T_M_CREDENTIALS_SUPP_20250704    union 
SELECT
    CCR_CREDENTIALS.value('(//CREDENTIALS//Username)[1]', 'nvarchar(MAX)') AS Username ,
    CCR_CREDENTIALS.value('(//CREDENTIALS//Password)[1]', 'nvarchar(MAx)') AS Password 
FROM
    T_M_CREDENTIALS_SUPP_20250704 

--FILTER THE NOT NULL VALUES (TEMPORARY TABLE)
select * from #hen where LoginUsername  is not null and LoginPassword is not null

--creating temporary table in xml column 
SELECT
    CCR_CREDENTIALS.value('(//CREDENTIALS//LoginUsername)[1]', 'nvarchar(MAX)') AS LoginUsername ,
    CCR_CREDENTIALS.value('(//CREDENTIALS//LoginPassword)[1]', 'nvarchar(MAx)') AS LoginPassword
into #temp
FROM T_M_CREDENTIALS_SUPP_20250704 

--REPLACE NULL VALUES
   --COALESCE() FUNCTIONS
select Loginusername,COALESCE(Loginusername,'jack') from #temp 
   --ISNULL() FUNCTIONS
select isnull(Loginusername,'jac'),isnull(LoginPassword,'@jac')from #temp 

--CREATING TEMPORARY TABLE
create table ##cock (LoginUsername varchar,Loginpassword varchar)
insert into ##COCK (LoginUsername,Loginpassword) VALUES('KARTHI','karthi@123')