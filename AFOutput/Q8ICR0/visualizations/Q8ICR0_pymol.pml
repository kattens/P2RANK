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

load "data/Q8ICR0", protein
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

load "data/Q8ICR0_points.pdb.gz", points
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
select surf_pocket1, protein and id [685,688,1747,687,638,640,642,649,650,637,1753,1755,1580,1596,1597,1621,1576,644,128,1211,809,1751,1754,1744,1743,667,828,660,1776,669,1777,653,659,656,145,810,672,811,1768,1609,1608,1639,1640,1233,1263,632,1216,1229,631,634,635,1227,630,793] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.349,0.702]
select surf_pocket2, protein and id [573,1101,1103,3663,3665,3669,2980,3631,3655,3657,3662,3656,3659,1102,729,503,769,789,2977,3633,3628,3632] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.404,0.361,0.902]
select surf_pocket3, protein and id [1647,1649,1650,1651,1297,1349,1329,1383,1407,1409,1382,1384,1380,1644,1646,1648,1665,1668,1669,1250,1251,1252,1255,1671,1398,1400,1434,1680,1678,1685,1688,1705] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.416,0.278,0.702]
select surf_pocket4, protein and id [565,560,1119,516,518,519,520,3688,3696,503,572,3655,3657,3662,3656,3659,3661,573,1103,3663,571,568,570] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.663,0.361,0.902]
select surf_pocket5, protein and id [439,440,443,2886,3402,2885,2907,2910,2912,3404,3400,3403,487,2939,2937,2940,3480,426,436,2840,2842,3379,3387,3477,3479,2914,2918,2920] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.616,0.278,0.702]
select surf_pocket6, protein and id [3522,3567,2932,3570,2866,2806,3534,3537,2868,2827,2829,2830,4141,4143,3540,2839,2803,2833,2835,2802,2832] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.878]
select surf_pocket7, protein and id [665,666,667,828,829,660,668,914,915,669,874,653,659,656,810,672,919,913,1768,1770,910,911,811,920,922,958,650,1755,1754] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.584]
select surf_pocket8, protein and id [3411,3451,3453,3454,1528,453,456,458,459,463,3421,3408,1496,1527,1002,1004,1005] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.620]
select surf_pocket9, protein and id [3411,3451,3453,3454,1528,1518,1520,3421,3423,1494,1496,1527,1005,3156,3157,3433,3145] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.380]
select surf_pocket10, protein and id [479,474,476,3822,375,3834,3821,3824,477,376,354,374,504,3796,3799,3841,3793,3794,505,357] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.361]
select surf_pocket11, protein and id [1611,1612,1901,1903,1919,1921,103,105,100,127,130,1897,1905,1907,101,128,1889] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.380,0.278]
select surf_pocket12, protein and id [153,151,152,190,1964,192,1877,1879,1868,1875,1869,1872,1928,1883,2250,1891] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.620,0.361]
select surf_pocket13, protein and id [68,2187,2189,2149,2151,2152,2153,2155,2341,2343,2345,2344,2347,2372,2160,2184,2186,2147,2150,2167] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.584,0.278]
select surf_pocket14, protein and id [1714,3095,3096,3069,2699,1423,1424,1426,2684,1050,3066,1400,1432,1433,1434] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.878,0.361]
select surf_pocket15, protein and id [1901,1903,1919,1921,2116,105,1905] 
set surface_color,  pcol15, surf_pocket15 
   

deselect

orient
