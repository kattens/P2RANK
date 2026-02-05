from pymol import cmd,stored

set depth_cue, 1
set fog_start, 0.4

set_color b_col, [36,36,85]
set_color t_col, [10,10,10]
set bg_rgb_bottom, b_col
set bg_rgb_top, t_col      
set bg_gradient

set  spec_power  =  200
set  spec_refl   =  0

load "data/O15865", protein
create ligands, protein and organic
select xlig, protein and organic
delete xlig

hide everything, all

color white, elem c
color bluewhite, protein
#show_as cartoon, protein
show surface, protein
#set transparency, 0.15

show sticks, ligands
set stick_color, magenta




# SAS points

load "data/O15865_points.pdb.gz", points
hide nonbonded, points
show nb_spheres, points
set sphere_scale, 0.2, points
cmd.spectrum("b", "green_red", selection="points", minimum=0, maximum=0.7)


stored.list=[]
cmd.iterate("(resn STP)","stored.list.append(resi)")    # read info about residues STP
lastSTP=stored.list[-1] # get the index of the last residue
hide lines, resn STP

cmd.select("rest", "resn STP and resi 0")

for my_index in range(1,int(lastSTP)+1): cmd.select("pocket"+str(my_index), "resn STP and resi "+str(my_index))
for my_index in range(1,int(lastSTP)+1): cmd.show("spheres","pocket"+str(my_index))
for my_index in range(1,int(lastSTP)+1): cmd.set("sphere_scale","0.4","pocket"+str(my_index))
for my_index in range(1,int(lastSTP)+1): cmd.set("sphere_transparency","0.1","pocket"+str(my_index))



set_color pcol1 = [0.361,0.576,0.902]
select surf_pocket1, protein and id [1751,1744,1621,1743,1746,1747,1753,1754,1768,1769,1771,811,1755,1576,1777,1776,656,659,651,653,142,147,1580,1597,1596,1609,1608,1263,128,667,669,660,640,642,644,650,688,637,638,1640,687,685,630,631,632,634,635,672,1211,1216,793,1229,1233,1639,809,810] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.310,0.702]
select surf_pocket2, protein and id [571,572,573,585,1101,1102,1103,1122,2980,789,2977,3669,503,3662,3663,3665,3655,3657,3631,2979,3628,3633,519,516,518,525,1119,3698,3659,3661,3656,3688,3696,570,568,560,729,752,1087] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.498,0.361,0.902]
select surf_pocket3, protein and id [1383,1688,1380,1381,1382,1398,1400,1407,1409,1434,1646,1647,1648,1649,1650,1651,1705,1328,1329,1330,1347,1295,1349,1297,1250,1251,1252,1255,1644,1680,1685,1665,1669,1671] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.525,0.278,0.702]
select surf_pocket4, protein and id [2918,2886,2885,2907,2910,2912,2842,2840,436,426,487,2939,3480,2937,2914,2940,439,440,443,3403,3379,3387,3400,3402,430,434,435,3479,3477,3404,458] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.851,0.361,0.902]
select surf_pocket5, protein and id [374,375,480,478,479,3793,3822,3824,3841,357,505,376,354,355,353,474,476,477,493,3796,3799,3794,509,504] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.600]
select surf_pocket6, protein and id [127,101,130,1905,1907,100,103,105,128,1611,1612,1919,1921,2116,1889] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.596]
select surf_pocket7, protein and id [2932,2866,2868,3537,3540,2830,4141,4143,3567,3570,3522,3534,2833,2832,2803,2827,2806,2826] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.325]
select surf_pocket8, protein and id [458,1005,1496,459,3451,3454,1527,1528,1002,456,453,3411,3453,3421] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.478,0.361]
select surf_pocket9, protein and id [68,2186,2187,2153,2343,2341,2344,2345,2347,2372,2151,2152,2155,2160,2167,2184] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.510,0.278]
select surf_pocket10, protein and id [1424,1425,3069,1426,2684,2699,3094,3095,3096,1714,1423,3066,1396,1400,1399,1432,1433,1434,1427] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.831,0.361]
select surf_pocket11, protein and id [2005,1813,1821,2022,2566,1512,1508,2585,2009,2011,2012,2013,2014,1815,1819,1820,2020,2021,2045] 
set surface_color,  pcol11, surf_pocket11 
   

deselect

orient
