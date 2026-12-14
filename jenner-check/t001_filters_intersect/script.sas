/* Echantillon fictif a la place des fichiers Excel (PROC IMPORT) du script d'origine */
data data_etudiants_socio;
  length nom $12 sexe $1 provenance $10 code_postal $7;
  input nom $ age sexe $ provenance $ code_postal $ frais_de_scolarite;
  datalines;
Alice 25 F Canada H3B1A1 1800
Bruno 44 M France H3B2C3 2100
Chloe 33 F France H2X1Y1 1950
David 52 M France H3B4D4 1700
Emma 29 F Canada H3C1B2 2000
Farid 41 M France H3B9Z9 1900
Gabrielle 38 F Canada H3B5E5 2200
Hugo 27 M France H4A1A1 1600
Ines 46 F France H3B7F7 2050
Jean 31 M Canada H2Y3G3 1850
Karim 60 M France H3B1K1 1750
Lea 35 F France H1A2B3 1990
;
run;

data data_etudiants_notes;
  input nom $ note_francais note_anglais note_math note_histoire note_physique bourse;
  datalines;
Alice 85 70 90 75 80 0
Bruno 60 45 40 70 65 1
Chloe 72 66 58 80 77 1
David 55 48 42 60 50 1
Emma 90 88 92 85 91 0
Farid 68 49 47 72 70 0
Gabrielle 74 80 61 79 68 1
Hugo 66 52 55 63 59 0
Ines 81 40 45 77 73 1
Jean 59 71 64 58 66 0
Karim 77 44 49 69 71 1
Lea 62 90 85 88 84 1
;
run;

*SQL;
proc sql;
create table data_etudiants_30 as 
select *
from data_etudiants_socio
where age> 30
;
quit;

/****************************************************************************************************
Q1-2:La table data_etudiants_H3B qui contiendra tous les étudiants qui ont pour habitation le RTA«H3B»
*****************************************************************************************************/

*SQL_LIKE;
proc sql;
create table data_etudiants_H3B as 
select *
from data_etudiants_socio
where code_postal like "H3B%" 
;
quit;

*OU SQL_SUBSTR;
proc sql;
create table data_etudiants_H3B as 
select *
from data_etudiants_socio
where SUBSTR(code_postal,1,3)="H3B" 
;
quit;


/****************************************************************************************************
Q1-3:La table data_etudiants_40_fr qui contiendra tous les étudiants ayant plus de 40 ans et étant
des Français.
*****************************************************************************************************/

*SQL;
proc sql;
create table data_etudiants_40_fr as 
select *
from data_etudiants_socio
where age>40 and provenance="France" 
;
quit;

/****************************************************************************************************
Q1-4:La table data_etudiants_f70 qui contiendra tous les étudiants ayant eu plus de 70 en français.
*****************************************************************************************************/

*SQL;
proc sql;
create table data_etudiants_f70 as 
select *
from data_etudiants_notes
where Note_Francais>70 
;
quit;

/****************************************************************************************************
Q1-5:La table data_etudiants_m50_a50 qui contiendra tous les étudiants ayant eu moins de 50 en math
et en anglais.
*****************************************************************************************************/

*SQL;
proc sql;
create table data_etudiants_m50_a50 as 
select *
from data_etudiants_notes
where Note_Math<50 and  Note_Anglais<50
;
quit;





/****************************************************************************************************
******************************************  Question 2	*********************************************

Quels sont les étudiants qui sont contenus à la fois dans la table data_etudiants_40_fr et 
data_etudiants_H3B.
La table créée se nommera data_etudiants40fr_H3B.

*****************************************************************************************************
*****************************************************************************************************/


proc sql;
create table data_etudiants40fr_H3B as 
select *
from data_etudiants_40_fr
INTERSECT
select *
from data_etudiants_H3B;


select * from data_etudiants40fr_H3B;
quit;



/****************************************************************************************************
Q2-1:Combien y a-t-il d'étudiants?                          
*****************************************************************************************************/

proc sql;
select count(*) from data_etudiants40fr_H3B;
quit;

/****************************************************************************************************                   
Q2-2:Quels sont les frais de scolarité de ces personnes?
 *****************************************************************************************************/
proc sql;
select Nom, Frais_de_scolarite from data_etudiants40fr_H3B;
quit;


