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
create table data_etudiants_40_fr as select * from data_etudiants_socio where age>40 and provenance="France";
create table data_etudiants_m50_a50 as select * from data_etudiants_notes where Note_Math<50 and  Note_Anglais<50;
quit;
proc sql number;
select nom
from data_etudiants_socio
except
select nom
from data_etudiants_30
except
select nom 
from data_etudiants_f70;
quit;


*Écrire une requête qui retourne les mêmes étudiants mais en utilisant les tables data_etudiants_socio
 et data_etudiants_notes;
*new;
proc sql number;
select t1.nom
from data_etudiants_socio t1
left join data_etudiants_notes t2 on t1.nom=t2.nom
where age<=30
and note_francais<=70; 
quit;

/****************************************************************************************************
******************************************  Question 6	*********************************************

Veuillez afficher le nom des étudiants ayant plus de 40 ans, étant des Français et ayant moins de 50 
en math et en anglais. Combien d'individus y a-t-il?

*****************************************************************************************************
*****************************************************************************************************/

proc sql number;
select a.nom
from data_etudiants_m50_a50 as a
inner join data_etudiants_40_fr as b on a.nom=b.nom;

quit;
 

*Même résultat en utilisant les tables initiales;
proc sql number;
select t1.nom
from data_etudiants_socio as t1
inner join data_etudiants_notes as t2 on t1.nom=t2.nom
where age>40 and provenance="France"  and note_anglais<50 and note_math<50;
quit;


/****************************************************************************************************
******************************************  Question 7	*********************************************

Pour tous les étudiants ayant plus de 30 ans, nous voulons savoir leur âge, leurs notes, leur 
sexe et leurs frais de scolarité. De plus nous voulons écarter tous les étudiants n'ayant pas eu 
de bourse. Nous ordonnerons cette nouvelle table (que nous nommerons data_etudiants_30_p60)par nom
par ordre décroissant
*****************************************************************************************************
*****************************************************************************************************/

proc sql;
create table data_etudiants_30_p60 as 
select a.nom, a.age, a.sexe, a.frais_de_scolarite, b.note_francais,
b.note_anglais,b.note_math,b.note_histoire,b.note_physique
from data_etudiants_30 as a 
left join data_etudiants_notes as b 
on a.nom=b.nom
where b.bourse=1
order by a.nom desc ;
quit;


/****************************************************************************************************
******************************************  Question 8	*********************************************

Quel est le nom et l'âge de l'étudiant.e qui a eu la meilleure moyenne générale?

*****************************************************************************************************
*****************************************************************************************************/


proc sql;
select nom,(note_francais+note_anglais+note_math+note_histoire+note_physique)/5 as avg_generale
from data_etudiants_notes
order by 2 desc
;

select  max((note_francais+note_anglais+note_math+note_histoire+note_physique)/5) as avg_generale
from data_etudiants_notes;
;
select t1.nom ,t2.age
from data_etudiants_notes t1
left join data_etudiants_socio t2 on t1.nom=t2.nom
where (note_francais+note_anglais+note_math+note_histoire+note_physique)/5=
		(select max(note_francais+note_anglais+note_math+note_histoire+note_physique)/5 from data_etudiants_notes)
;
quit;


/****************************************************************************************************
*****************************************************************************************************/

