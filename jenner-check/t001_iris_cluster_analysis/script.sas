/*GRIP : The Sparks Foundation
Data Science and Business Analytics Intern
Prepared By : Rutvi Shah
Task 2 : Prediction using Unsupervised ML */


/* Iris.csv sample (same columns as the original file), inline so the script is self-contained */
data WORK.IRIS;
	infile datalines dsd truncover;
	input Id SepalLengthCm SepalWidthCm PetalLengthCm PetalWidthCm Species :$20.;
datalines;
1,5.1,3.5,1.4,0.2,Iris-setosa
2,4.9,3.0,1.4,0.2,Iris-setosa
3,4.7,3.2,1.3,0.2,Iris-setosa
4,4.6,3.1,1.5,0.2,Iris-setosa
5,5.0,3.6,1.4,0.2,Iris-setosa
6,5.4,3.9,1.7,0.4,Iris-setosa
7,4.6,3.4,1.4,0.3,Iris-setosa
8,5.0,3.4,1.5,0.2,Iris-setosa
9,4.4,2.9,1.4,0.2,Iris-setosa
10,4.9,3.1,1.5,0.1,Iris-setosa
51,7.0,3.2,4.7,1.4,Iris-versicolor
52,6.4,3.2,4.5,1.5,Iris-versicolor
53,6.9,3.1,4.9,1.5,Iris-versicolor
54,5.5,2.3,4.0,1.3,Iris-versicolor
55,6.5,2.8,4.6,1.5,Iris-versicolor
56,5.7,2.8,4.5,1.3,Iris-versicolor
57,6.3,3.3,4.7,1.6,Iris-versicolor
58,4.9,2.4,3.3,1.0,Iris-versicolor
59,6.6,2.9,4.6,1.3,Iris-versicolor
60,5.2,2.7,3.9,1.4,Iris-versicolor
101,6.3,3.3,6.0,2.5,Iris-virginica
102,5.8,2.7,5.1,1.9,Iris-virginica
103,7.1,3.0,5.9,2.1,Iris-virginica
104,6.3,2.9,5.6,1.8,Iris-virginica
105,6.5,3.0,5.8,2.2,Iris-virginica
106,7.6,3.0,6.6,2.1,Iris-virginica
107,4.9,2.5,4.5,1.7,Iris-virginica
108,7.3,2.9,6.3,1.8,Iris-virginica
109,6.7,2.5,5.8,1.8,Iris-virginica
110,7.2,3.6,6.1,2.5,Iris-virginica
;
RUN;
/** Print the results. **/
PROC PRINT DATA=WORK.IRIS (obs=15); 
RUN;

/* Checking the contents of the datasets */
proc means data=work.iris N Nmiss mean median max min;
	var sepallengthcm--petalwidthcm;
run;

/* Perfoming Cluster Analysis */
ods graphics on;
proc cluster data = work.iris method = centroid ccc print=15 outtree=Work.IRIS;
var sepallengthcm--petalwidthcm;
run;
ods graphics off;

/* Retaining 3 clusters */
proc tree noprint ncl=3 out=Work.IRIS;
copy sepallengthcm--petalwidthcm;
run;

/* To create a Scatterplot */
proc candisc out = IRIS;
class cluster;
var petalwidthcm: sepallengthcm:;
run;

proc sgplot data = Work.IRIS;
title "Cluster Analysis for IRIS datasets";
scatter y = can2 x = can1 / group = cluster transparency=0.1;
run;
