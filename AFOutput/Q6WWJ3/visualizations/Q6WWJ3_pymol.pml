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

load "data/Q6WWJ3", protein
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

load "data/Q6WWJ3_points.pdb.gz", points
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
select surf_pocket1, protein and id [156,158,862,864,1230,148,489,1231,848,850,150,2277,1220,1594,854,1223,2283,2287,1597,1356,151,152,172,515,881,882,520,887,888,889,513,514,883,884,173,541,542,540,488,490,282,491,495,1246,2303,2307,2308,1618,1245,1954,1963,2298,1608,1617,1619,1949,2291,1941,1943,2278,1595,1939,1942,1593,1596,1726,1925,2065,1623,1251,2327,2328,178,197,199,2329,2330,2312,1269,906,908,1271,1272,1969,2311,1624,1643,1960,1964,1987,1990] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.349,0.702]
select surf_pocket2, protein and id [3572,3573,3574,3575,2980,3254,3255,3269,3272,3855,2958,3555,2939,2951,3237,3249,3251,3570,3571,3257,3549,3846,3860,3866,3560,3565,3278,3864,3863] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.404,0.361,0.902]
select surf_pocket3, protein and id [4588,4590,4592,4594,4595,3864,4599,3885,3888,4928,4922,4925,4932,2531,2533,2547,2532,2543,2545,4586,3855,3857,2527,2957,2958,3846,4956,4931] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.416,0.278,0.702]
select surf_pocket4, protein and id [2473,2476,2477,2508,2929,2931,2915,2918,2470,28,39,2008,40,43] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.663,0.361,0.902]
select surf_pocket5, protein and id [2010,2012,2146,1973,2140,1669,1668,1662,2632,2621,2624,1647,1649,1991,2139,2142] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.616,0.278,0.702]
select surf_pocket6, protein and id [4904,4586,3857,4572,4578,4580,4914,2517,2520,2518,2522,2513,2527,2492,2940,2498,2945,4922] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.878]
select surf_pocket7, protein and id [7196,7207,7222,7208,6597,6600,6973,6975,6589,6996,6998,7211,7034,7035,7213,6976,6999,7032] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.584]
select surf_pocket8, protein and id [6349,6339,6341,6343,6479,6575,6571,6480,6376,6378,6577,6379,6612,6380,6313,6315,6317,6319,6538,6540,6541,6517] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.620]
select surf_pocket9, protein and id [2973,2974,3420,3012,3290,3291,3414,3415,3422,3430,3431,3432] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.380]
select surf_pocket10, protein and id [7031,7080,7081,7033,7387,7181,7183,7386,7172,7350,7035,7058,7180,7177] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.361]
select surf_pocket11, protein and id [2907,2910,21,22,23,2012,2014,2146,2144,2898,2892,2897,2631,5,2133,1,2154,2134] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.380,0.278]
select surf_pocket12, protein and id [2625,2610,2618,2477,2506,2353,2335,1994,1996,1997,1998,1999,2000,2354,2616,2480,2481,5068,5069,2495,2501,2605,2491,5048,2483,5045,5046,5052] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.620,0.361]
select surf_pocket13, protein and id [1628,1631,1315,1514,1405,1525,1527,1316,1808,1810,1819,1822,1805] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.584,0.278]
select surf_pocket14, protein and id [3311,3404,3401,3324,3085,3086,3426,3183,3189,3198,3201,3205] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.878,0.361]
select surf_pocket15, protein and id [4995,4994,2808,2810,2720,2726,2712,4974,4976,4977,2688,4971,4973,4975,4998,2754,2758,2738,2730,2807,2687] 
set surface_color,  pcol15, surf_pocket15 
   

deselect

orient
