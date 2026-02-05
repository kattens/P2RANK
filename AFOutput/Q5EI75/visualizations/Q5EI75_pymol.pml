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

load "data/Q5EI75", protein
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

load "data/Q5EI75_points.pdb.gz", points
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
select surf_pocket1, protein and id [1416,1418,1421,1454,1455,1456,2807,1419,2809,1450,1452,2505,1458,2801,2803,2813,2800,2806,1453,2060,1423,1430,2122,2124,1386,1427,1429,2513,2855,2095,2804,2064,2066,2068,2078,2045,2053,2058,2044,2046,2047,2049] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [1759,2978,1774,1757,1760,1756,2980,3238,3241,3316,1776,2974,2976,2977,2979,3013,3159,3327,3351,3355,1775,3313,3314,2950] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [75,77,2961,68,69,104,105,106,116,117,2991,2995,3018,3020,3021,2956,2984,2985,2986,2988,2989,2958,2987,2953,2955] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [4421,4095,4393,4060,4352,4392,4378,4059,4351,4353,4128,4094,3463,3496,4069,4071,4061,4062] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [369,370,372,727,352,414,388,390,373,737,351,700,701,702,703,735,309,335,314,318,320] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [1277,1278,2698,2733,2108,2106,1297,1308,2741,1346,1350,1275,2703,2709,1309,1315,2132] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [2524,2562,2523,161,2597,2599,1130,1133,1134,2489,162,1131,1194,1166,2530,2532,2526,2570] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [1125,1398,1401,1437,1477,1070,1065,1102,1107,2463,2464,2465,1478,2461,2227,2228,1446,2470,1445] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [2144,2146,1051,1077,1053,1010,1009,2129,1042,1357,2169,2168,1038,1045] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [3491,3493,3497,3498,3165,3166,3168,3171,3536,3537,3167,3504,3531,3533,3534,3131,3135,3136,3120] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
