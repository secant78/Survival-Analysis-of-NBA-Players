*input datas, inline sample rows of Players.csv, player_data.csv and Seasons_Stats.csv;
data WORK.Players;
  infile datalines dsd truncover;
  length var1 8 Player $40 height 8 weight 8 collage $40 born 8 birth_city $30 birth_state $30;
  input var1 Player $ height weight collage $ born birth_city $ birth_state $;
  datalines;
0,Alex Acker,196,83,Pepperdine University,1983,Compton,California
1,Hassan Adams,193,99,University of Arizona,1984,Inglewood,California
2,Rafael Addison,201,97,Syracuse University,1964,Jersey City,New Jersey
3,Jeff Adrien,201,111,University of Connecticut,1986,Brookline,Massachusetts
4,Maurice Ager,196,91,Michigan State University,1984,Detroit,Michigan
5,Blake Ahearn,188,86,Missouri State University,1984,St. Louis,Missouri
6,Solomon Alabi,216,113,Florida State University,1988,Kaduna,Nigeria
7,Mark Alarie,203,98,Duke University,1963,Phoenix,Arizona
8,Gary Alexander,201,108,University of South Florida,1969,Jacksonville,Florida
9,Joe Alexander,203,104,West Virginia University,1986,Kaohsiung,Taiwan
10,Victor Alexander,206,120,Iowa State University,1969,Detroit,Michigan
11,John Amaechi,208,122,Pennsylvania State University,1970,Boston,Massachusetts
12,David Andersen,208,104,Augsburg College,1943,Minneapolis,Minnesota
13,James Anderson,198,96,Oklahoma State University,1989,El Dorado,Arkansas
14,Chris Anstey,213,112,,1975,Melbourne,Australia
15,Rafael Araujo,211,127,Brigham Young University,1980,Curitiba,Brazil
16,Milos Babic,213,108,Tennessee Technological University,1968,Kraljevo,Serbia
17,Gene Banks,201,97,Duke University,1959,Philadelphia,Pennsylvania
18,Ken Bannister,206,106,Saint Augustine's College,1960,Baltimore,Maryland
19,Esteban Batista,208,122,,1983,Montevideo,Uruguay
20,DeJuan Blair,201,122,University of Pittsburgh,1989,Pittsburgh,Pennsylvania
21,Josh Boone,208,107,University of Connecticut,1984,Mount Airy,Maryland
;
run;

proc contents data=players;
run;

data WORK.player_data;
  infile datalines dsd truncover;
  length name $40 year_start 8 year_end 8 position $5 height $6 weight 8 birth_date 8 college $40;
  format birth_date datetime20.;
  input name $ year_start year_end position $ height $ weight birth_date :datetime20. college $;
  datalines;
Alex Acker,2006,2009,G,6-5,185,21JAN1983:00:00:00,Pepperdine University
Hassan Adams,2007,2009,G,6-4,220,20JUN1984:00:00:00,University of Arizona
Rafael Addison,1987,1997,F-G,6-7,215,22JUL1964:00:00:00,Syracuse University
Jeff Adrien,2011,2015,F,6-7,245,10FEB1986:00:00:00,University of Connecticut
Maurice Ager,2007,2011,G,6-5,202,09FEB1984:00:00:00,Michigan State University
Blake Ahearn,2008,2012,G,6-2,190,27MAY1984:00:00:00,Missouri State University
Solomon Alabi,2011,2012,C,7-1,251,21MAR1988:00:00:00,Florida State University
Mark Alarie,1987,1991,F,6-8,217,11DEC1963:00:00:00,Duke University
Gary Alexander,1994,1994,F,6-7,240,01NOV1969:00:00:00,University of South Florida
Joe Alexander,2009,2010,F,6-8,230,26DEC1986:00:00:00,West Virginia University
Victor Alexander,1992,2002,C-F,6-9,265,31AUG1969:00:00:00,Iowa State University
John Amaechi,1996,2003,C-F,6-10,270,26NOV1970:00:00:00,Pennsylvania State University
David Andersen,2010,2011,C,6-11,245,23JUN1980:00:00:00,
James Anderson,2011,2016,G-F,6-6,213,25MAR1989:00:00:00,Oklahoma State University
Chris Anstey,1998,2000,C,7-0,249,01JAN1975:00:00:00,
Rafael Araujo,2005,2007,C,6-11,280,12AUG1980:00:00:00,Brigham Young University
Milos Babic,1991,1992,C-F,7-0,240,23NOV1968:00:00:00,Tennessee Technological University
Gene Banks,1982,1987,F-G,6-7,215,15MAY1959:00:00:00,Duke University
Ken Bannister,1985,1991,F-C,6-9,235,01APR1960:00:00:00,Saint Augustine's College
Esteban Batista,2006,2007,F-C,6-10,270,02SEP1983:00:00:00,
DeJuan Blair,2010,2016,F-C,6-7,270,22APR1989:00:00:00,University of Pittsburgh
Josh Boone,2007,2010,F-C,6-10,237,21NOV1984:00:00:00,University of Connecticut
;
run;

proc contents data=player_data;
run;

data WORK.Seasons_Stats;
  infile datalines dsd truncover;
  length Player $ 40 Pos $ 6 Tm $ 6;
  input var1 Year Player $ Pos $ Age Tm $ G GS MP PER TS_ _3PAr FTr ORB_ DRB_ TRB_ AST_ STL_ BLK_ TOV_ USG_ blanl OWS DWS WS WS_48 blank2 OBPM DBPM BPM VORP FG FGA FG_ _3P _3PA _3P_ _2P _2PA _2P_ eFG_ FT FTA FT_ ORB DRB TRB AST STL BLK TOV PF PTS;
  datalines;
17663,2006,Alex Acker,SG,23,DET,5,0,35,-2.4,0.281,0.313,0,3.4,13.7,8.5,17.9,1.6,0,20,27.2,,-0.2,0,-0.2,-0.23,,-10.4,-1.9,-12.3,-0.1,4,16,0.25,1,5,0.2,3,11,0.273,0.281,0,0,,1,4,5,4,1,0,4,4,9
19339,2009,Alex Acker,SG,26,TOT,25,0,199,10.4,0.448,0.263,0.132,4.5,9.6,7,10.2,1.3,1.5,8,20.1,,-0.1,0.1,0,-0.011,,-3.6,-2.4,-6,-0.2,30,76,0.395,7,20,0.35,23,56,0.411,0.441,5,10,0.5,8,16,24,12,5,4,7,9,72
19340,2009,Alex Acker,SG,26,DET,7,0,20,16,0.379,0.364,0.182,0,12,5.9,9.1,5.5,3.9,0,28.3,,0,0,0,0.009,,-3.2,1,-2.3,0,4,11,0.364,0,4,0,4,7,0.571,0.364,1,2,0.5,0,2,2,1,2,1,0,0,9
19341,2009,Alex Acker,SG,26,LAC,18,0,179,9.8,0.46,0.246,0.123,5,9.3,7.1,10.3,0.9,1.2,9.3,19.2,,-0.1,0,0,-0.013,,-3.6,-2.8,-6.4,-0.2,26,65,0.4,7,16,0.438,19,49,0.388,0.454,4,8,0.5,8,14,22,11,3,3,7,9,63
18227,2007,Hassan Adams,SG,22,NJN,61,8,495,13,0.577,0.007,0.267,8.4,9.9,9.2,4.5,1.8,0.6,12.7,16.3,,0.5,0.5,1,0.095,,-2.4,-1.2,-3.6,-0.2,75,135,0.556,0,1,0,75,134,0.56,0.556,24,36,0.667,35,42,77,13,17,4,22,47,174
19342,2009,Hassan Adams,SG,24,TOR,12,0,52,0.4,0.352,0,0.462,2.3,13.4,7.9,2.8,1,1.5,20.4,17.4,,-0.2,0,-0.2,-0.144,,-10.6,-1.3,-12,-0.1,4,13,0.308,0,0,,4,13,0.308,0.308,3,6,0.5,1,6,7,1,1,1,4,4,11
8305,1987,Rafael Addison,SF,22,PHO,62,12,711,11.9,0.5,0.151,0.193,6.6,10.1,8.4,9.1,1.8,0.6,13.1,23.6,,-0.1,0.5,0.4,0.024,,-2.1,-2.4,-4.4,-0.4,146,331,0.441,16,50,0.32,130,281,0.463,0.465,51,64,0.797,41,65,106,45,27,7,54,75,359
10453,1992,Rafael Addison,SF,27,NJN,76,8,1175,10.9,0.477,0.113,0.176,5.7,9.3,7.4,8.1,1.2,1.4,9,17.5,,0.8,0.7,1.5,0.063,,-2.3,-1.5,-3.8,-0.5,187,432,0.433,14,49,0.286,173,383,0.452,0.449,56,76,0.737,65,100,165,68,28,28,46,109,444
10916,1993,Rafael Addison,SF,28,NJN,68,15,1164,8.4,0.484,0.083,0.17,4.2,8.2,6.2,6.8,1,0.6,12.7,18.2,,-0.1,1,0.9,0.038,,-3.4,-1.2,-4.6,-0.8,182,411,0.443,7,34,0.206,175,377,0.464,0.451,57,70,0.814,45,87,132,53,23,11,64,125,428
11845,1995,Rafael Addison,SF,30,DET,79,16,1776,11.3,0.521,0.142,0.169,4.4,11.6,8,9.9,1.5,1,10.8,17.8,,0.9,0.6,1.5,0.04,,-1.9,-1.5,-3.4,-0.6,279,586,0.476,24,83,0.289,255,503,0.507,0.497,74,99,0.747,67,175,242,109,53,25,76,236,656
12295,1996,Rafael Addison,SF,31,CHH,53,0,516,9.6,0.489,0.055,0.133,5.8,15.6,10.6,9.2,0.9,1.3,13.4,17.7,,0,0.2,0.2,0.019,,-3.8,-1.5,-5.2,-0.4,77,165,0.467,0,9,0,77,156,0.494,0.467,17,22,0.773,25,65,90,30,9,9,27,74,171
12841,1997,Rafael Addison,SF,32,CHH,41,3,355,10.6,0.476,0.164,0.23,6.7,8.6,7.7,15.5,1.2,0.6,11.2,20.1,,0.2,0.1,0.4,0.048,,-1.8,-2.5,-4.3,-0.2,49,122,0.402,8,20,0.4,41,102,0.402,0.434,22,28,0.786,19,26,45,34,8,3,17,52,128
20501,2011,Jeff Adrien,PF,24,GSW,23,0,196,11.3,0.457,0,0.352,13,20.7,16.8,7.3,1,1.9,12.6,16.1,,0.1,0.1,0.2,0.051,,-3.9,-1.2,-5.1,-0.2,23,54,0.426,0,0,,23,54,0.426,0.426,11,19,0.579,23,35,58,10,4,5,9,28,57
21127,2012,Jeff Adrien,PF,25,HOU,8,0,63,11.2,0.493,0,0.75,9.1,31.6,20.3,2.4,0,2.4,8.6,16.8,,0.1,0.1,0.1,0.106,,-5.4,-2.3,-7.7,-0.1,7,16,0.438,0,0,,7,16,0.438,0.438,7,12,0.583,5,17,22,1,0,2,2,13,21
21680,2013,Jeff Adrien,PF,26,CHA,52,5,713,13.4,0.493,0.012,0.595,10.6,21.2,15.7,8.3,1.3,3.1,13.1,15.6,,0.5,0.4,1,0.064,,-3,-0.2,-3.3,-0.2,72,168,0.429,0,2,0,72,166,0.434,0.429,65,100,0.65,68,128,196,36,18,27,32,80,209
22257,2014,Jeff Adrien,PF,27,TOT,53,12,961,17.4,0.553,0,0.433,11.8,24.8,18.2,6.8,1.3,3,10.6,17.3,,1.6,1.1,2.7,0.134,,-1.4,0.3,-1.1,0.2,143,275,0.52,0,0,,143,275,0.52,0.52,76,119,0.639,102,204,306,38,24,36,39,108,362
22258,2014,Jeff Adrien,PF,27,CHA,25,0,256,14.9,0.559,0,0.625,14.5,24.4,19.4,4.1,1.4,4.6,13.6,10.6,,0.4,0.5,0.9,0.17,,-2.5,2.9,0.4,0.2,22,40,0.55,0,0,,22,40,0.55,0.55,13,25,0.52,33,55,88,7,7,15,8,35,57
22259,2014,Jeff Adrien,PF,27,MIL,28,12,705,18.4,0.552,0,0.4,10.9,25,17.7,7.7,1.3,2.4,10.1,19.7,,1.2,0.6,1.8,0.121,,-0.9,-0.7,-1.6,0.1,121,235,0.515,0,0,,121,235,0.515,0.515,63,94,0.67,69,149,218,31,17,21,31,73,305
22868,2015,Jeff Adrien,PF,28,MIN,17,0,215,14.2,0.494,0,0.864,11.9,29.6,20.5,10.5,0.9,3.3,12.9,14.3,,0.2,0.2,0.4,0.087,,-2.7,0.5,-2.2,0,19,44,0.432,0,0,,19,44,0.432,0.432,22,38,0.579,23,54,77,15,4,9,9,30,60
18228,2007,Maurice Ager,SG,22,DAL,32,1,214,2.9,0.408,0.214,0.471,0.6,11,5.9,5,1,1.1,15.1,21.7,,-0.5,0.2,-0.3,-0.06,,-7.5,-1.8,-9.3,-0.4,22,70,0.314,5,15,0.333,17,55,0.309,0.35,20,33,0.606,1,20,21,7,4,3,15,27,69
18745,2008,Maurice Ager,SG,23,TOT,26,3,165,1.8,0.363,0.292,0.185,2.8,6.3,4.6,8,0,0.4,7.9,21.3,,-0.4,0,-0.4,-0.114,,-6.8,-4.5,-11.3,-0.4,21,65,0.323,3,19,0.158,18,46,0.391,0.346,6,12,0.5,4,9,13,8,0,1,6,17,51
18746,2008,Maurice Ager,SG,23,DAL,12,3,77,-4.4,0.253,0.296,0.222,1.6,4.4,3,7.4,0,1,9.2,19.8,,-0.3,0,-0.3,-0.181,,-9.6,-3.5,-13.1,-0.2,5,27,0.185,0,8,0,5,19,0.263,0.185,5,6,0.833,1,3,4,4,0,1,3,11,15
18747,2008,Maurice Ager,SG,23,NJN,14,0,88,7.1,0.443,0.289,0.158,3.9,7.9,5.9,8.4,0,0,6.9,22.7,,-0.1,0,-0.1,-0.056,,-4.4,-5.4,-9.8,-0.2,16,38,0.421,3,11,0.273,13,27,0.481,0.461,1,6,0.167,3,6,9,4,0,0,3,6,36
19344,2009,Maurice Ager,SG,24,NJN,20,0,97,2.2,0.365,0.14,0.186,3.6,8.7,6.1,5.3,0.6,1.7,7.9,24.4,,-0.3,0,-0.3,-0.133,,-8.5,-4.3,-12.8,-0.3,15,43,0.349,0,6,0,15,37,0.405,0.349,4,8,0.5,3,7,10,3,1,2,4,17,34
20503,2011,Maurice Ager,SG,26,MIN,4,0,29,10.1,0.682,0.364,0,0,7.9,3.8,6,1.7,0,26.7,22,,0,0,0,-0.015,,-2.7,-3.6,-6.3,0,6,11,0.545,3,4,0.75,3,7,0.429,0.682,0,0,,0,2,2,1,1,0,4,4,15
18748,2008,Blake Ahearn,PG,23,MIA,12,0,177,9,0.495,0.596,0.544,0.7,12.4,6.4,17.2,1.8,0,18.5,23.2,,-0.1,0.1,0,-0.006,,-2.8,-2.8,-5.6,-0.2,15,57,0.263,10,34,0.294,5,23,0.217,0.351,30,31,0.968,1,18,19,19,6,0,16,20,70
19345,2009,Blake Ahearn,PG,24,SAS,3,0,19,12.9,0.581,0.667,0.333,0,6.2,3.1,16,2.9,0,12.7,20.1,,0,0,0.1,0.149,,0.6,-1.8,-1.1,0,2,6,0.333,2,4,0.5,0,2,0,0.5,2,2,1,0,1,1,2,1,0,1,3,8
21129,2012,Blake Ahearn,PG,27,UTA,4,0,30,-7.3,0.357,0.643,0,0,7.7,3.8,5.2,0,0,26.3,28.4,,-0.2,0,-0.2,-0.315,,-10.3,-6,-16.3,-0.1,4,14,0.286,2,9,0.222,2,5,0.4,0.357,0,0,,0,2,2,1,0,0,5,4,10
20507,2011,Solomon Alabi,C,22,TOR,12,0,59,2,0.189,0,0.133,13.7,14.4,14.1,4.6,1.8,2.6,15.9,14.3,,-0.2,0,-0.2,-0.142,,-8.2,0,-8.2,-0.1,3,15,0.2,0,0,,3,15,0.2,0.2,0,2,0,7,7,14,2,2,2,3,5,6
21130,2012,Solomon Alabi,C,23,TOR,14,0,122,14.2,0.418,0,0.222,14.6,30.4,22.6,4.1,0.9,6,11.2,17.2,,0,0.2,0.2,0.083,,-5.6,1.5,-4.1,-0.1,13,36,0.361,0,0,,13,36,0.361,0.361,7,8,0.875,15,32,47,3,2,9,5,11,33
8308,1987,Mark Alarie,PF,23,DEN,64,25,1110,12.5,0.516,0.02,0.228,6.5,14.2,10.1,8.9,0.9,1.4,10.3,18.8,,0.7,0.7,1.5,0.064,,-2.1,-1.5,-3.6,-0.4,217,443,0.49,2,9,0.222,215,434,0.495,0.492,67,101,0.663,73,141,214,74,22,28,56,138,503
8687,1988,Mark Alarie,PF,24,WSB,63,0,769,11.6,0.508,0.06,0.163,10.1,13.2,11.6,7.7,0.6,0.9,13.5,19.9,,0.3,0.6,0.9,0.058,,-1.4,-1.5,-3,-0.2,144,300,0.48,4,18,0.222,140,282,0.496,0.487,35,49,0.714,70,90,160,39,10,12,50,107,327
9117,1989,Mark Alarie,PF,25,WSB,74,5,1141,13.3,0.531,0.088,0.202,9.5,15.2,12.2,7.8,1,1.1,11.7,18.7,,1.2,1,2.2,0.093,,-0.7,-1,-1.8,0.1,206,431,0.478,13,38,0.342,193,393,0.491,0.493,73,87,0.839,103,152,255,63,25,22,62,160,498
9551,1990,Mark Alarie,PF,26,WSB,82,10,1893,14.1,0.51,0.062,0.169,8.5,12.8,10.7,10.5,1.5,1.2,10.7,20.4,,1.5,1.6,3.1,0.079,,-0.4,-0.6,-1,0.5,371,785,0.473,10,49,0.204,361,736,0.49,0.479,108,133,0.812,151,223,374,142,60,39,101,219,860
10013,1991,Mark Alarie,PF,27,WSB,42,1,587,11.3,0.496,0.093,0.213,7.6,14.2,10.9,11.2,1.3,0.8,14,20.3,,0.1,0.6,0.6,0.05,,-2.4,-1.1,-3.6,-0.2,99,225,0.44,5,21,0.238,94,204,0.461,0.451,41,48,0.854,41,76,117,45,15,8,40,88,244
11363,1994,Gary Alexander,PF,24,TOT,11,0,55,8.6,0.529,0,0.643,14.7,16.8,15.8,5.4,2.9,0,30.8,21,,-0.1,0.1,0,-0.032,,-5.1,-0.7,-5.8,-0.1,8,14,0.571,0,0,,8,14,0.571,0.571,3,9,0.333,7,8,15,2,3,0,8,10,19
11364,1994,Gary Alexander,PF,24,MIA,4,0,12,0.8,0.347,0,1,9.4,19,14.2,11.5,0,0,25.8,13.9,,0,0,0,-0.09,,-6.9,-1.4,-8.3,0,1,2,0.5,0,0,,1,2,0.5,0.5,0,2,0,1,2,3,1,0,0,1,3,2
11365,1994,Gary Alexander,PF,24,CLE,7,0,43,10.7,0.564,0,0.583,16.2,16.2,16.2,3.7,3.7,0,31.7,23,,-0.1,0.1,0,-0.015,,-4.6,-0.6,-5.1,0,7,12,0.583,0,0,,7,12,0.583,0.583,3,7,0.429,6,6,12,1,3,0,7,7,17
19348,2009,Joe Alexander,SF,22,MIL,59,0,716,10.1,0.494,0.188,0.339,6.9,12.3,9.5,9.5,1.1,3.4,15.6,20.9,,-0.3,0.7,0.4,0.03,,-3.4,0.2,-3.3,-0.2,102,245,0.416,16,46,0.348,86,199,0.432,0.449,58,83,0.699,44,71,115,42,15,29,52,107,278
19925,2010,Joe Alexander,SF,23,CHI,8,0,29,2.8,0.273,0.167,0.5,7.8,11.3,9.6,9.3,1.8,2.6,0,11.3,,0,0,0,0.03,,-5.2,1.5,-3.7,0,1,6,0.167,0,1,0,1,5,0.2,0.167,2,3,0.667,2,3,5,2,1,1,0,9,4
10456,1992,Victor Alexander,C,22,GSW,80,28,1350,13.9,0.561,0.002,0.325,8.7,18.3,13.6,3.1,1.5,2.7,14.8,18.3,,1.1,1.4,2.5,0.09,,-2.2,-0.7,-2.9,-0.3,243,459,0.529,0,1,0,243,458,0.531,0.529,103,149,0.691,106,230,336,32,45,62,91,176,589
10919,1993,Victor Alexander,C,23,GSW,72,59,1753,14.3,0.548,0.033,0.243,8.4,18.4,13.4,7.8,0.9,1.9,14,20,,1.6,1.4,3,0.083,,-1.2,-0.5,-1.8,0.1,344,667,0.516,10,22,0.455,334,645,0.518,0.523,111,162,0.685,132,288,420,93,34,53,120,218,809
11366,1994,Victor Alexander,C,24,GSW,69,39,1318,14,0.539,0.026,0.257,9.5,15.7,12.6,7.3,1,1.5,13.3,20.2,,1.1,1.1,2.3,0.083,,-1.3,-1.4,-2.8,-0.3,266,502,0.53,2,13,0.154,264,489,0.54,0.532,68,129,0.527,114,194,308,66,28,32,86,168,602
11847,1995,Victor Alexander,C,25,GSW,50,29,1237,12.8,0.53,0.056,0.134,7.7,18.4,13,7.8,1.1,1.6,13.8,18.8,,0.3,0.8,1.1,0.044,,-2.4,-0.3,-2.7,-0.2,230,447,0.515,6,25,0.24,224,422,0.531,0.521,36,60,0.6,87,204,291,60,28,29,76,145,502
15510,2002,Victor Alexander,C,32,DET,15,0,97,9.2,0.367,0.039,0.157,8.6,26.6,17.6,11.5,0,0.7,8.4,28.9,,-0.3,0.1,-0.1,-0.073,,-7.9,-3.5,-11.4,-0.2,18,51,0.353,0,2,0,18,49,0.367,0.353,4,8,0.5,7,22,29,6,0,1,5,6,40
12299,1996,John Amaechi,PF,25,CLE,28,3,357,3.1,0.456,0,0.471,4.8,14.8,9.7,4.1,1,2.7,28.7,16.8,,-0.9,0.4,-0.6,-0.075,,-9.1,0.1,-9,-0.6,29,70,0.414,0,0,,29,70,0.414,0.414,19,33,0.576,13,39,52,9,6,11,34,49,77
14477,2000,John Amaechi,C,29,ORL,80,53,1684,13.2,0.505,0.009,0.416,4,13.2,8.6,9.1,1,1.5,14.4,24.1,,0.6,1.8,2.4,0.067,,-2.7,-0.9,-3.6,-0.7,306,700,0.437,1,6,0.167,305,694,0.439,0.438,223,291,0.766,62,204,266,95,35,37,139,161,836
14976,2001,John Amaechi,C,30,ORL,82,36,1710,8.7,0.455,0.012,0.471,4.9,12.7,8.7,7,0.8,1.2,14.8,21.7,,-1.3,1.4,0,0.001,,-5.1,-1.8,-6.9,-2.1,237,592,0.4,0,7,0,237,585,0.405,0.4,176,279,0.631,77,191,268,74,28,29,124,175,650
15514,2002,John Amaechi,PF,31,UTA,54,0,586,5.4,0.412,0,0.633,10.6,11.8,11.2,7.8,0.6,1.4,20.6,20.6,,-1,0.3,-0.7,-0.056,,-6.2,-2.1,-8.3,-0.9,54,166,0.325,0,0,,54,166,0.325,0.325,67,105,0.638,52,57,109,29,7,10,55,64,175
16014,2003,John Amaechi,C,32,UTA,50,1,474,3.1,0.351,0,0.441,6.9,12.5,9.8,6.8,1.6,1.1,19.4,17,,-1.1,0.4,-0.7,-0.07,,-7,-0.5,-7.5,-0.7,37,118,0.314,0,0,,37,118,0.314,0.314,25,52,0.481,26,51,77,21,14,7,34,50,99
19934,2010,David Andersen,C,29,HOU,63,0,891,12.1,0.497,0.229,0.197,6.7,20.6,13.4,8.1,0.9,1,9.1,20.2,,0.4,0.9,1.3,0.07,,-2.5,-1.3,-3.8,-0.4,147,340,0.432,27,78,0.346,120,262,0.458,0.472,46,67,0.687,54,154,208,44,15,12,37,119,367
20516,2011,David Andersen,PF,30,TOT,40,0,373,10.9,0.513,0.19,0.182,6.4,21,13.6,5.6,0.7,2,14.4,19.1,,-0.1,0.3,0.3,0.032,,-4,-1.3,-5.3,-0.3,56,121,0.463,8,23,0.348,48,98,0.49,0.496,14,22,0.636,20,64,84,13,5,9,22,40,134
20517,2011,David Andersen,PF,30,TOR,11,0,150,13.8,0.559,0.213,0.149,6.2,21.1,13.4,7.3,1,1.5,13.8,17.3,,0.1,0.1,0.2,0.063,,-1.7,-1.6,-3.3,0,23,47,0.489,3,10,0.3,20,37,0.541,0.521,7,7,1,8,26,34,7,3,3,8,11,56
20518,2011,David Andersen,PF,30,NOH,29,0,223,8.9,0.484,0.176,0.203,6.5,20.9,13.6,4.5,0.5,2.2,14.8,20.2,,-0.2,0.3,0.1,0.012,,-5.4,-1.2,-6.6,-0.3,33,74,0.446,5,13,0.385,28,61,0.459,0.48,7,15,0.467,12,38,50,6,2,6,14,29,78
20519,2011,James Anderson,SF,21,SAS,26,2,286,8.5,0.529,0.568,0.222,0.8,8.3,4.7,9.2,0.5,1.5,12.8,16.4,,0.1,0.2,0.3,0.051,,-1.9,-1.5,-3.4,-0.1,31,81,0.383,18,46,0.391,13,35,0.371,0.494,14,18,0.778,2,21,23,18,3,6,13,24,94
21141,2012,James Anderson,SG,22,SAS,51,2,603,8.8,0.483,0.391,0.299,3.1,11.8,7.5,9.6,0.7,0.2,13.2,17.2,,0.1,0.4,0.5,0.04,,-2.2,-1.4,-3.6,-0.2,66,174,0.379,19,68,0.279,47,106,0.443,0.434,39,52,0.75,16,63,79,41,8,2,30,35,190
21697,2013,James Anderson,SG-SF,23,TOT,39,2,401,13.9,0.539,0.476,0.222,5.2,15,10.2,15.8,1.9,0.9,15.3,18,,0.4,0.4,0.9,0.106,,-0.1,0,-0.1,0.2,52,126,0.413,21,60,0.35,31,66,0.47,0.496,24,28,0.857,18,54,72,42,15,5,25,25,149
21698,2013,James Anderson,SF,23,SAS,10,0,94,13,0.587,0.44,0.36,3.9,12.8,8.6,13.9,1.6,1.5,19.5,17.6,,0.1,0.1,0.2,0.109,,-1,0.3,-0.7,0,11,25,0.44,5,11,0.455,6,14,0.429,0.54,7,9,0.778,3,11,14,9,3,2,7,7,34
21699,2013,James Anderson,SG,23,HOU,29,2,307,14.2,0.526,0.485,0.188,5.6,15.7,10.7,16.4,2,0.7,14.1,18.1,,0.4,0.3,0.7,0.105,,0.2,-0.1,0,0.2,41,101,0.406,16,49,0.327,25,52,0.481,0.485,17,19,0.895,15,43,58,33,12,3,18,18,115
22275,2014,James Anderson,SG,24,PHI,80,62,2309,10.9,0.53,0.49,0.148,2.7,11.7,7,9.9,1.6,1,12.2,15.9,,0.9,0.9,1.9,0.039,,-1.2,-1.3,-2.5,-0.3,309,717,0.431,115,351,0.328,194,366,0.53,0.511,77,106,0.726,59,241,300,149,74,28,106,154,810
23533,2016,James Anderson,SG,26,SAC,51,15,721,6,0.469,0.483,0.163,2,10.9,6.5,7.7,1.4,1.6,18,13.7,,-0.6,0.4,-0.3,-0.017,,-3.9,-0.3,-4.2,-0.4,67,178,0.376,23,86,0.267,44,92,0.478,0.441,22,29,0.759,13,73,86,41,21,14,42,54,179
13428,1998,Chris Anstey,C,23,DAL,41,8,680,13.2,0.455,0.069,0.32,8.5,17.4,12.8,8.7,2.4,2.8,13.5,20.5,,-0.2,0.9,0.6,0.044,,-3.6,0.5,-3.1,-0.2,92,231,0.398,3,16,0.188,89,215,0.414,0.405,53,74,0.716,53,104,157,35,31,27,41,95,240
13971,1999,Chris Anstey,C,24,DAL,41,4,470,9.2,0.418,0.05,0.345,8.3,14.9,11.6,9.3,2.1,2,14,18.2,,-0.2,0.4,0.3,0.027,,-3.3,0.3,-3.1,-0.1,50,139,0.36,0,7,0,50,132,0.379,0.36,34,48,0.708,35,62,97,27,18,13,26,98,134
14482,2000,Chris Anstey,C,25,CHI,73,11,1007,15.1,0.512,0.016,0.404,10.3,22.5,16.3,13.2,1.5,1.8,15.7,23.1,,0.6,1.3,1.9,0.09,,-2.4,-0.2,-2.5,-0.1,161,364,0.442,1,6,0.167,160,358,0.447,0.444,116,147,0.789,90,190,280,65,29,25,80,180,439
17093,2005,Rafael Araujo,C,24,TOR,59,41,736,7.1,0.492,0.017,0.314,8.9,19.7,14.2,3.4,1.5,0.8,20.7,15.6,,-0.4,0.7,0.3,0.016,,-5.2,-0.7,-5.9,-0.7,76,175,0.434,1,3,0.333,75,172,0.436,0.437,43,55,0.782,59,126,185,16,21,8,52,157,196
17676,2006,Rafael Araujo,C,25,TOR,52,34,601,4.5,0.385,0.007,0.193,8.4,21.5,14.6,3.7,2.1,0.8,21.1,15.3,,-1.2,0.4,-0.8,-0.066,,-6.9,-0.6,-7.5,-0.8,53,145,0.366,0,1,0,53,144,0.368,0.366,15,28,0.536,43,101,144,15,24,6,42,104,121
18240,2007,Rafael Araujo,C,26,UTA,28,0,248,8.3,0.463,0,0.446,10.8,21.5,16.2,6.1,1.3,0.7,17.9,17.1,,-0.1,0.3,0.1,0.027,,-4.5,-0.7,-5.2,-0.2,27,65,0.415,0,0,,27,65,0.415,0.415,18,29,0.621,22,44,66,10,6,2,17,39,72
10026,1991,Milos Babic,PF,22,CLE,12,0,52,6,0.391,0,0.632,13.4,6.7,10,10.9,1,1.2,17.1,24.6,,-0.1,0,-0.1,-0.085,,-6,-2.6,-8.6,-0.1,6,19,0.316,0,0,,6,19,0.316,0.316,7,12,0.583,6,3,9,4,1,1,5,7,19
10471,1992,Milos Babic,C,23,MIA,9,0,35,18.3,0.545,0,0.615,6.3,29.1,17.6,26.4,1.4,0,23.2,25.8,,0,0,0,0.057,,-2.6,-0.4,-3,0,6,13,0.462,0,0,,6,13,0.462,0.462,6,8,0.75,2,9,11,6,1,0,5,0,18
6460,1982,Gene Banks,SF,22,SAS,80,4,1700,14.7,0.515,0.012,0.325,9.9,16,13,11.5,1.5,0.5,12.5,19.9,,1.9,1.6,3.5,0.099,,0.4,-0.1,0.3,1,311,652,0.477,0,8,0,311,644,0.483,0.477,145,212,0.684,157,254,411,147,55,17,106,199,767
6838,1983,Gene Banks,PF,23,SAS,81,81,2722,16.7,0.579,0.005,0.303,9.2,15.1,12.3,13.7,1.3,0.4,14.1,17.7,,5.9,2,7.9,0.14,,2.8,0.4,3.2,3.6,505,919,0.55,0,5,0,505,914,0.553,0.55,196,278,0.705,222,390,612,279,78,21,171,229,1206
7227,1984,Gene Banks,PF,24,SAS,80,66,2600,15.4,0.606,0.008,0.361,8.5,15.2,11.9,12,1.8,0.5,16.1,15.4,,4.5,1.7,6.2,0.115,,2.3,1.2,3.6,3.6,424,747,0.568,1,6,0.167,423,741,0.571,0.568,200,270,0.741,204,378,582,254,105,23,166,256,1049
7570,1985,Gene Banks,SF,25,SAS,82,41,2091,14.5,0.642,0.006,0.521,7.4,16.4,12,14,1.4,0.3,18.8,14.3,,3.9,1.8,5.6,0.13,,1.3,0.5,1.8,2,289,493,0.586,1,3,0.333,288,490,0.588,0.587,199,257,0.774,133,312,445,234,65,13,140,220,778
7934,1986,Gene Banks,SF,26,CHI,82,33,2139,15.5,0.559,0.028,0.371,9.1,10,9.5,16.6,1.8,0.3,14.8,17.9,,3.7,0.6,4.3,0.097,,2.4,-0.7,1.8,2,356,688,0.517,0,19,0,356,669,0.532,0.517,183,255,0.718,178,182,360,251,81,10,139,212,895
8315,1987,Gene Banks,SF,27,CHI,63,39,1822,12.6,0.58,0.011,0.316,7,12.3,9.6,13,1.4,0.6,17.7,14.8,,1.9,1.7,3.6,0.095,,-0.3,0.5,0.2,1,249,462,0.539,0,5,0,249,457,0.545,0.539,112,146,0.767,115,193,308,170,52,17,113,173,610
7571,1985,Ken Bannister,PF,24,NYK,75,50,1404,7.3,0.481,0,0.431,8.7,18.9,13.6,3.9,1.3,1.7,21,19.7,,-2.2,1.4,-0.8,-0.028,,-5.5,-0.5,-6,-1.4,209,445,0.47,0,0,,209,445,0.47,0.47,91,192,0.474,108,222,330,39,38,40,141,279,509
7935,1986,Ken Bannister,PF,25,NYK,70,15,1405,10.4,0.511,0.002,0.52,6.8,19.7,13,4.6,1.5,1.1,18,21.4,,-1.3,2,0.7,0.025,,-4.5,-0.1,-4.6,-0.9,235,479,0.491,0,1,0,235,478,0.492,0.491,131,249,0.526,89,233,322,42,42,24,129,208,601
9130,1989,Ken Bannister,PF,28,LAC,9,2,130,17.9,0.624,0.028,1.472,4.9,22.1,13.6,3.2,2.5,0.9,11.9,20.4,,0.3,0.2,0.4,0.15,,-1.7,-2,-3.7,-0.1,22,36,0.611,0,1,0,22,35,0.629,0.611,30,53,0.566,6,27,33,3,7,2,8,17,74
9563,1990,Ken Bannister,PF,29,LAC,52,1,589,7.6,0.492,0.006,0.683,7.7,14,10.9,4.3,1.4,0.7,17.4,18,,-0.5,0.5,0.1,0.005,,-4.8,-1.5,-6.2,-0.6,77,161,0.478,0,1,0,77,160,0.481,0.478,52,110,0.473,39,73,112,18,17,7,44,92,206
10029,1991,Ken Bannister,PF,30,LAC,47,3,339,7.8,0.506,0.012,0.802,10.6,20,15.3,3.6,0.7,1.2,18.6,16.1,,-0.2,0.4,0.2,0.028,,-5,-1.2,-6.3,-0.4,43,81,0.531,0,1,0,43,80,0.538,0.531,25,65,0.385,34,62,96,9,5,7,25,73,111
17705,2006,Esteban Batista,PF,22,ATL,57,3,495,7.1,0.489,0.013,0.663,14.4,20.7,17.5,2.1,1.6,1.7,26.9,13,,-0.2,0.3,0.1,0.011,,-4.9,-1.7,-6.6,-0.6,34,80,0.425,0,1,0,34,79,0.43,0.425,33,53,0.623,61,83,144,7,15,11,38,111,101
18260,2007,Esteban Batista,PF,23,ATL,13,0,81,12.5,0.524,0,0.438,10.3,34.6,22.3,8.1,2,0,17.3,13.1,,0,0.1,0.2,0.101,,-3.8,-0.1,-4,0,8,16,0.5,0,0,,8,16,0.5,0.5,4,7,0.571,7,23,30,4,3,0,4,13,20
19974,2010,DeJuan Blair,PF,20,SAS,82,23,1494,17.7,0.564,0.004,0.325,16,25.1,20.6,7.1,1.8,1.9,16.5,20.8,,1.8,2.8,4.6,0.147,,-0.7,1.4,0.7,1,275,495,0.556,0,2,0,275,493,0.558,0.556,88,161,0.547,200,326,526,65,50,39,112,224,638
20573,2011,DeJuan Blair,PF,21,SAS,81,65,1734,17.1,0.524,0.003,0.235,14.8,22.9,18.9,7.1,2.8,1.7,14.9,20.1,,1.5,3.2,4.8,0.132,,-1.1,2.2,1.1,1.3,292,583,0.501,0,2,0,292,581,0.503,0.501,90,137,0.657,215,350,565,77,95,42,113,213,674
21175,2012,DeJuan Blair,PF,22,SAS,64,62,1363,17.6,0.549,0.002,0.236,13.2,16.3,14.8,9.2,2.2,0.6,14.2,21.7,,2.2,1.8,4,0.142,,0.8,0.8,1.6,1.2,269,504,0.534,0,1,0,269,503,0.535,0.534,73,119,0.613,154,197,351,78,59,12,92,168,611
21735,2013,DeJuan Blair,PF,23,SAS,61,16,851,14.6,0.543,0.004,0.258,9.5,21.1,15.6,8.3,2.2,0.9,14,19,,0.7,1.5,2.2,0.126,,-2,1.3,-0.8,0.3,142,271,0.524,0,1,0,142,270,0.526,0.524,44,70,0.629,66,164,230,45,37,10,49,112,328
22318,2014,DeJuan Blair,PF,24,DAL,78,13,1214,17.3,0.557,0.005,0.308,13.3,21.6,17.5,8.9,2.5,1.4,14.7,19.6,,1.8,1.5,3.4,0.133,,-0.2,0.8,0.6,0.8,210,393,0.534,0,2,0,210,391,0.537,0.534,77,121,0.636,139,229,368,70,60,21,77,192,497
22924,2015,DeJuan Blair,PF,25,WAS,29,0,180,7.7,0.469,0,0.105,10.3,24.5,17.5,2.6,2,0.4,17.9,18.3,,-0.2,0.3,0.1,0.033,,-6.4,-1,-7.4,-0.2,26,57,0.456,0,0,,26,57,0.456,0.456,4,6,0.667,16,40,56,3,7,1,13,41,56
23570,2016,DeJuan Blair,C,26,WAS,29,0,218,5.4,0.414,0.015,0.191,10.1,19.4,14.6,7.3,1.8,0.7,16.9,17.8,,-0.3,0.3,-0.1,-0.015,,-6.3,-0.1,-6.4,-0.2,28,68,0.412,0,1,0,28,67,0.418,0.412,5,13,0.385,20,37,57,11,8,2,15,53,61
18277,2007,Josh Boone,PF,22,NJN,61,0,669,14.6,0.587,0,0.602,11.4,19.6,15.5,2.6,0.9,2.5,13.2,17.4,,0.9,0.8,1.7,0.122,,-3,-1.4,-4.4,-0.4,99,171,0.579,0,0,,99,171,0.579,0.579,56,103,0.544,64,112,176,10,11,21,33,94,254
18801,2008,Josh Boone,PF,23,NJN,70,53,1773,14.8,0.543,0,0.5,12.5,20.8,16.6,5.3,1.1,2.7,11.4,15.4,,1.9,1.8,3.7,0.1,,-1.8,0.6,-1.2,0.3,238,434,0.548,0,0,,238,434,0.548,0.548,99,217,0.456,192,317,509,55,36,61,68,155,575
19404,2009,Josh Boone,C,24,NJN,62,7,995,13.3,0.513,0,0.397,12.3,18.7,15.4,5,1.2,3.9,11,13.3,,0.9,0.9,1.8,0.089,,-2.4,1.1,-1.3,0.2,113,214,0.528,0,0,,113,214,0.528,0.528,32,85,0.376,104,154,258,31,22,48,31,106,258
19982,2010,Josh Boone,PF,25,NJN,63,28,1045,13.7,0.509,0,0.26,13.1,22,17.4,4.6,1.5,3.4,13,12.5,,0.7,1.1,1.8,0.084,,-3,1.1,-1.9,0,117,223,0.525,0,0,,117,223,0.525,0.525,19,58,0.328,124,191,315,29,30,48,37,111,253
;
run;

proc contents data=Seasons_Stats;
run;

*tidy up, change formats and modify units;
**************************************************************************************************

******************************************Player_data file*****************************************;
Proc sort data=player_data;
 by name;
run;

Data Player_data1;
 set player_data;
 *set year to date format;
 Year_start=mdy(1,1,year_start);
 Year_end=mdy(1,1,year_end);
 birth_date=datepart(birth_date);
 format year_start year4. year_end year4. birth_date MMDDYY10.;
 *uniform the name variable to player;
 rename name=player;
 *spliting the height to feet and inch;
 feet=input(scan(height,1,"-"),f1.);
 inch=input(scan(height,2,"-"),f2.);
 Drop height;
Run;

Data Player_data2;
  set player_data1;
  * putting the height together, and calculate to cm;
  Height_cm= (feet*12+inch)*2.54;
  drop feet inch;
  *calculate the weight from lb to kg;
  weight_kg=round(weight*0.453592,0.01);
  Drop weight;
run;

***********************************************************************************************
******************************************players file*****************************************;
Proc sort data=players;
by player;
run;

Data Players1;
  set players;
  * var1 is the counting var with no meaning;
  drop var1;
  *format born from num to date;
  born=mdy(1,1,born);
  format born Year4.;
  rename height=height_cm weight=weight_kg;
run;


*****************************************************************************************************
******************************************seasons_stats file*****************************************;
proc sort data=seasons_stats;
by player;
run;
*deleting empty variables, observations, rename;
data seasons_stats1;
  set seasons_stats;
  *delete empty obs;
  if player="" then delete;
  *delete empty vars;
  drop var1 PER _3PAr ORB_ DRB_ TRB_ AST_ STL_ BLK_ TOV_ USG_ blanl blank2 DBPM BPM VORP _3P _3PA STL BLK 
  ORB DRB OBPM TOV _3P_;
  *get the names of var meanningful;
  rename year=season POS=position Tm=Team G=Games TS_=TrueShootingPercentage MP = MinutesPlayed GS = GamesStarted
         FTr=FreeThrowRate OWS=OffensiveWinShares DWS=DefensiveWinShares WS=WinShares WS_48=WinSharesPer48Min
         FG=FieldGoals FGA=FieldGoalAttempts FG_=FieldGoalPercentage _2P_=_2P_Percentage 
         eFG_=EffectiveFieldGoalPercentage FT=FreeThrows FTA=FreeThrowAttempts FT_=FreeThrowPercentage
         AST=Assists PF=PersonalFouls PTS=Points TRB=TotalRebounds;
run;

proc contents data=seasons_stats1;
run;

*deleted 67 obs (24691-24624), 53 to 26 vars;
*readded games started and minutes played variables

*formating;
data seasons_stats2;
 set seasons_stats1;
 *format seasons to date;
 season=mdy(1,1,season);
 format season year4.;
run;


********************************************************************************************************
**********************************merging table player_data and players*********************************;
Proc sort data=player_Data2;
 by player;
run;
Proc sort data=players1;
 by player;
run;

*join two tables 
create var play_name with players in both table
(there are incomplete names and names with * in player1),
the weight and the height in two tables are a little different,
fill in the college info;

Proc sql;
  create table Player_full as
   select players1.player as player1, 
         player_data2.player as player2,
     case when player2 contains player1
       then player2
       when player1 contains player2
       then player2
       when player1 is missing
       then player2
       else player1
       end as player_name,
     birth_date, born, birth_city, Birth_state, year_start, year_end, position,
   Case when players1.height_cm=.
        then player_data2.height_cm
        else players1.height_cm
        end as height_cm, 
   case when players1.weight_kg=.
        then player_data2.weight_kg
        else players1.weight_kg
        end as weight_kg,
    case when players1.collage=""
       then player_data2.college
       else players1.collage
       end as college
    from Players1 right join player_data2
    on players1.player= player_data2.player;
quit;

*drop the dup vars;
data Player_final;
   set player_full;
   drop player1 player2 born;
   rename player_name=player;
   run;

*******************************************ADD VARIABLES NEEDED*****************************************

*calculate the vars needed;
data player_final1;
   set player_final;
   start_age=round(((year_start-birth_date-int(int((year_start-birth_date)/365)/4))/365),1);
   Career_length=int((year_end-year_start-int(int((year_end-year_start)/365)/4))/365);
   BMI=weight_kg/((Height_cm/100)**2);
   *add variable swing man;
   if length(position)=3 then do;
   Swing_man="Yes";
   end;
   if length(position)=1 then do;
   Swing_man="No";
   end;
   if position="" then do;
   Swing_man="NA";
   end;
   *edit position, switch position c-f to f-c and g-f to f-g;
   if position="C-F" then position="F-C";
   else if position="G-F" then position="F-G";
run;

*********************more data set editing to perform analysis***********************************;
*********************credit: Sean****************************************************************;


*********************adding censor column to player_final1 data set**********;
data player_final1_edit;
	set player_final1;
	censor = 1;

	
proc print data = seasons_stats2 (obs = 50);


****************getting counts and averages for relevant columns in the season stats data set************;

proc sql;
create table player_seasons_total1 as
 select player, season, games, points, trueshootingpercentage, freethrowrate, assists, 
 freethrowpercentage, team
  from seasons_stats2
   order by player;
quit;

	
proc sql;
  create table player_season_count as
  select player, count(season) as seasons, avg(games) as avg_games, avg(points) as avg_points,
  avg(trueshootingpercentage) as avg_shootingpercentage, avg(freethrowrate) as avg_freethrowrt,
  avg(assists) as avg_assists, avg(freethrowpercentage) as avg_freethrowpct, count(distinct team) as team_count
 from player_seasons_total1
  group by player;
quit;


*******************merge the edited player data set and seasons data set together********************;
data combined3;
	merge player_final1_edit player_season_count;
	by player;
	
*******************turn all relevant variables into categorical variables****************************;
	
data player_career_length;
	set combined3;
	* bmi categories determined by official bmi chart;
	if bmi lt 18.5 then bmi_recode = 'Underweight';
	else if bmi ge 18.5 and bmi lt 25 then bmi_recode = 'Normal';
	else if bmi ge 25 and bmi lt 30 then bmi_recode = 'Overweight';
	else if bmi ge 30 then bmi_recode = 'Obese';
	
	/*
	average number of games levels:
	0 to 24%	0 - 22.5000
	25 to 49% 	22.5 - 43.5714
	50 to 74% 	43.5714 - 59.4211
	75 to 100%	59.4211 and up
	50 and 75 has been combined
	*/

	if avg_games lt 22.5000 and avg_games ge 0 then average_games = 'low';
	else if avg_games lt 43.5714 and avg_games ge 22.5000 then average_games = 'medium';
	else if avg_games ge 43.5714 then average_games = 'high';



	*average shooting percentage levels: 
	0 to 20th percentile: very low (0 - .454)
	21st to 40th percentile: low (.454 - .49018)	
	41st to 60th percentile: medium (.49018 - .51344)
	61st to 80th percentile: high	(.51344 - .53833)
	81st to 100 percentile: very high (.53833 - 1);
	
	if avg_shootingpercentage le .454 and avg_shootingpercentage ge 0 then average_shootingpercentage = 'very low';
	else if avg_shootingpercentage le 0.49018 and avg_shootingpercentage gt .454 then average_shootingpercentage = 'low';
	else if avg_shootingpercentage le 0.51344 and avg_shootingpercentage gt 0.49018
	then average_shootingpercentage = 'medium';
	else if avg_shootingpercentage le 0.53833 and avg_shootingpercentage gt 0.51344
	then average_shootingpercentage = 'high';
	else if avg_shootingpercentage gt 0.53833 then average_shootingpercentage = 'very high';
	
	/*
	Quantiles for assists column
		95%	264.667
		90%	199.091
		75% Q3	104.273
		50% Median	42.000
		25% Q1	11.000
	*/
	
	if avg_assists le 11.000 and avg_assists ge 0 then average_assists = '25pct';
	else if avg_assists le 42.000 and avg_assists gt 11.000 then average_assists = 'median';
	else if avg_assists le 104.273 and avg_assists gt 42.000 then average_assists = '75pct';
	else if avg_assists le 199.091 and avg_assists gt 104.273 then average_assists = '90pct';
	else if avg_assists le 264.667 and avg_assists gt 199.091 then average_assists = '95pct';
	else if avg_assists gt 264.667 then average_assists = 'greater than 95 pct';
	
	/*

	Quantiles for points column
		95%	1041.455
		90%	817.231
		75% Q3	492.667	
		50% Median	222.688
		25% Q1	62.000
	*/
	
	if avg_points le 62.000 and avg_points ge 0 then average_points = '25pct';
	else if avg_points le 222.688 and avg_points gt 62.000 then average_points = 'median';
	else if avg_points le 492.667 and avg_points gt 222.688 then average_points = '75pct';
	else if avg_points le 817.231 and avg_points gt 492.667 then average_points = '90pct';
	else if avg_points le 1041.455 and avg_points gt 817.231 then average_points = '95pct';
	else if avg_points gt 1041.455 then average_points = 'greater than 95 pct';
		
	*average free throw percentage levels: 
	0 to 20th percentile: very low (0 - .6)
	21st to 40th percentile: low (.6 - .685)	
	41st to 60th percentile: medium (.685 - .7436)
	61st to 80th percentile: high	(.7436 - .79733)
	81st to 100 percentile: very high (.79733 - 1);
	
	if avg_freethrowpct lt 0.6 and avg_freethrowpct ge 0 then average_ft_pct = 'very low';
	else if avg_freethrowpct lt 0.685 and avg_freethrowpct ge 0.6 then average_ft_pct = 'low';
	else if avg_freethrowpct lt 0.7436 and avg_freethrowpct ge 0.685 then average_ft_pct = 'medium';
	else if avg_freethrowpct lt 0.79733 and avg_freethrowpct ge 0.7436 then average_ft_pct = 'high';
	else if avg_freethrowpct ge 0.79733 then average_ft_pct = 'very high';
	
	*starting age levels extremely subjective. didn't use traditional statistics to determine levels;
	if start_age=18 or start_age = 19 then starting_age = '18 or 19';
	else if start_age=20 then starting_age = '20 years';
	else if start_age=21 then starting_age = '21 years';
	else if start_age=22 then starting_age = '22 years';
	else if start_age gt 22 and start_age le 25 then starting_age = '23 to 25';
	else if start_age gt 25 then starting_age = 'greater than 25';
	
 	if team_count > 1 then multiple_teams = 'Yes';
 	else if team_count = 1 then multiple_teams = 'No';
	run;
	
proc lifetest data = combined3 method=km nelson plots=(s,h(BW=4));
	time seasons*Censor(0);
	run;
	
RUN;

****************kaplan-meier curves for swing man***************************;

ods output ProductLimitEstimates = ple;
PROC LIFETEST DATA = player_career_length METHOD=KM Nelson PLOTS=(h,h(BW=4 kernel=E)) 
outsurv=out2 conftype= linear confband = all alpha=0.05;
TIME seasons*censor(0);
strata swing_man;
TITLE1 FONT="Arial 10pt" HEIGHT=1 BOLD 'Kaplan-Meier Curve --overall';
RUN;
