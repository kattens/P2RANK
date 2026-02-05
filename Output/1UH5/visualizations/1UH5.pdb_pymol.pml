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

load "data/1UH5.pdb", protein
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

load "data/1UH5.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [3828,3058,3059,3060,3066,3070,3069,2253,2265,2250,2211,2212,2213,3057,3054,3055,3843,3863,3888,3861,3557,3558,3556,3108,3803,3806,3809,3895,3922,3072,3075,3243,3244,3245,2687,3062,3064,3065,2703,2699,2701,2704,3079,2229,2216,2222,2223,2225,2226,2233,3833,2445,2683,2417,2415,2416,2418,2419,2421,2423,3836,3838,3076,3077,3078,3837,3855,3106,3107,2697,2709,3827,3829,3839,3840,2249,2231,2232,2444,3794,2260,2262,3440,3442,3447,3793,3455,3456,3457,3459,3446,3583,3584,3458,3460,3461,3537,3535,3798,3800] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [1639,108,103,106,99,1680,1683,1684,1687,1681,1672,1673,1674,1678,96,1645,1648,1736,1738,1651,1654,1655,1292,1300,1380,1382,1707,1303,1705,953,1302,1304,1729,1305,1306,111,906,58,59,61,903,904,1285,1284,1429,1428,919,1403,907,909,910,915,1682,917,918,920,922,928,1402,78,921,68,115,75,66] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [1754,1756,1757,1786,1787,1350,1367,1785,2091,2115,2116,2123,2096,2097,2099,2095,2093,2094,1760,1762,1763,1781,1783,2144,2145,1638,1302,1304,1312,1306,1728,2072,2075,1650,1649,1641,1315,1317,1342,1343,1359,1360,1355] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [3942,4264,3941,3944,3945,3946,3921,3796,3805,3461,3514,3515,3505,3510,3522,3793,3459,3887,3919,3922,3913,3915,3916,3519,4268,4260,4263,4266,4285,4262,4241,4244,4292,4283,4284,3470,3472,3467] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [1682,918,78,924,926,68,69,58,59,60,61,904,62,908,911,56,57,261,262,63,248,257,536,540,263,266,267,269,265,913,914,268,1088,1089,1090,1091,1092,550,552,556,557,562,1675,1678,96] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [2698,2709,2708,2719,2720,3246,3247,2419,2420,2422,2840,2842,2793,2792,2437] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [4049,4053,4054,4061,4045,4046,4047,4048,2308,2275,2237,2277,2568,2569,2571] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
