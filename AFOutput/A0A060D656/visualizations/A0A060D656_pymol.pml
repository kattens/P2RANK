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

load "data/A0A060D656", protein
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

load "data/A0A060D656_points.pdb.gz", points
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
select surf_pocket1, protein and id [112,111,116,117,121,1344,1347,1352,1385,1387,873,902,908,910,900,904,861,863,867,848,866,845,1353,1356,1359,862,864,865,1368,320,1365,1367,1375,1034,1031,124,360,425,426,317,125,353,358,359,901,322,343,344,347,348,350,345,1523,1604,1605,342,316,432,433,464,466,970,909,939,916,917,945,941,942,943,430,434,114,463,465,459,461,462,472,386] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [4253,4270,4342,4089,4092,4103,3598,3596,3374,3378,3379,4278,4281,4307,4306,4327,3190,3191,4371,4373,4341,3231,3229,3362,3400,4285,4301,3363,3365,3364,4329,4331,4333,4334,4073,4094,4271,3401,4574,4575,4592,4594,4265,4083,4079,4268,2888,2891,3164,4330,4332,4359,4361] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [4725,244,246,247,248,4724,4726,4728,250,251,296,249,144,245,233,3114,203,3089,4735,3087,4749,4755,4752,146,1549,1550,145,3075,4936,4929,4722,297,3080,3102,3107,3108,3110,3112,3085,3088] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [2195,2208,2210,2223,2226,2214,2791,2201,2633,2637,2681,2793,2199,2200,2198,2768,2764,2766,2767,2765,2656,2662,2673,2228,2229,2230,2218,2676,2648,2680,2634,2677] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [479,483,1502,1505,482,1314,1331,502,505,507,1854,1483,1484,1485,98,101] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [1737,1739,2689,2668,2691,2670,1835,451,453,455,1502,1832,1726,1854] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [769,806,997,1001,1003,1154,1156,1278,1274,734,1273,1137,746,749,989,1134,766] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [2880,2886,2887,2888,2891,2876,2920,2881,2866,4559,4573,4574,4575,4594,4271,4560,4558] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [4922,4924,4925,3075,4923,4752,4754,3140,3120,3125,3135,3073,3080,3102,3116,3108,3112] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
