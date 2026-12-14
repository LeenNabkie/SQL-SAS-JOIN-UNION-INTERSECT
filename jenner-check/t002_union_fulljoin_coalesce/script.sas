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

proc sql;
create table data_etudiants_30 as 
select *
from data_etudiants_socio
where age> 30
;
quit;

proc sql;
create table data_etudiants_H3B as 
select *
from data_etudiants_socio
where code_postal like "H3B%" 
;
quit;

proc sql;
create table data_etudiants_f70 as 
select *
from data_etudiants_notes
where Note_Francais>70 
;
quit;
proc sql;
create table data_etudiants30_40_H3B_1900 as 
select *
from data_etudiants_30
where age<=40
union 
select *
from data_etudiants_H3B
where frais_de_scolarite>=1900;
quit;




/****************************************************************************************************
******************************************  Question 4	*********************************************

Veuillez créer une nouvelle table qui possèdera tous les étudiants qui ont plus de 30 ans ou une note
supérieure à 70 en français. Cette table comprendra seulement les colonnes suivantes: « nom », « age»
et « note_anglais ». Vous la nommerez data_etudiants_30_f70
*****************************************************************************************************
*****************************************************************************************************/


proc sql;
create table Data_etudiants_30_f70 as 
select nom_all,age,note_anglais from(select
t1.nom as nom_t1,t2.nom as nom_t2,
t1.age ,t2.note_anglais ,
case 
when t1.nom="" then t2.nom
when t2.nom="" then t1.nom 
else t1.nom end as nom_all
from data_etudiants_30 as t1 
full join Data_etudiants_f70 as t2 
on t1.nom=t2.nom);
quit;

*SQL COALESCE() Function:Retourne la première valeur non nulle dans une liste;
proc sql;
create table test_Data_etudiants_30_f70_1 as 
select coalesce(t1.nom ,t2.nom) as nom,
t1.age,t2.note_anglais
from data_etudiants_30 as t1 
full join 
data_etudiants_f70 as t2 
on t1.nom=t2.nom;
quit;



