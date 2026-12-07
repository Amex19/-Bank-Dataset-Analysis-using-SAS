/* Sample rows standing in for Bank.Bankcustomer (the original reads it through
   libname Bank on a local Windows path). Same variable names as the project. */
data Bankcustomer;
  length Branch $3;
  do i = 1 to 80;
    DDA     = (mod(i*i+3*i,7) ne 0 or mod(i,4) = 1);
    AcctAge = round(0.3 + mod(i*7,185)/10, 0.1);
    if mod(i,11) = 0 then AcctAge = .;
    Age     = 16 + mod(i*13,79);
    if mod(i,9) = 0 then Age = .;
    Income  = 1 + mod(i*17,126);
    if mod(i,7) = 0 then Income = .;
    CRScore = 510 + mod(i*29,310);
    NSF     = (mod(i,12) = 0);
    LOC     = (mod(i,4) = 0);
    MTG     = (mod(i,6) = 0);
    CC      = (mod(i,3) ne 0);
    if mod(i,10) = 0 then CC = .;
    CCPurc  = mod(i,6);
    Teller  = mod(i*3,22);
    Checks  = mod(i*5,50);
    Branch  = cats('B', put(mod(i,8)+1,1.));
    output;
  end;
  drop i;
run;

PROC SQL;
CREATE TABLE  Bankcustomer_variables As
SELECT DDA,
       AcctAge, Age,Income, CRScore,	
	   NSF, LOC, MTG, CC, CCPurc,   
	   Teller, checks,Branch
	   FROM Bankcustomer
	   ;
	   QUIT;

PROC STDIZE DATA = Bankcustomer_variables OUT= Bankcustomer_var_replaced METHOD= MEDIAN REPONLY;
 VAR AcctAge;
RUN;

PROC MEANS DATA = Bankcustomer_var_replaced MAXDEC = 2 N NMISS P25 P75 QRANGE ;
 VAR AcctAge;
 OUTPUT OUT=  AcctAge_1 P25 = Q1 P75=Q3 QRANGE=IQR;
RUN;

