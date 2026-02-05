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

load "data/A0A060D1X5", protein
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

load "data/A0A060D1X5_points.pdb.gz", points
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
select surf_pocket1, protein and id [1342,320,1354,1383,1385,871,1350,1351,897,900,901,902,906,870,898,861,862,863,864,866,867,869,859,865,116,121,111,1345,1373,1032,845,848,851,1029,358,359,360,899,347,348,353,322,343,344,345,350,124,125,317,316,1357,1602,1603,1363,1365,1366,433,434,907,937,939,941,943,940,908,464,993,968,914,915,426,432,459,461,462,463,465,466,470,472,386] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [3362,3398,3357,3360,3399,3372,4283,4590,4301,4303,3356,3188,4090,4092,4102,4339,3594,3596,4101,4077,3230,3376,3377,4069,4081,4087,4279,4573,4305,4251,4268,4340,4072,2886,2889,4592,4263,4269,3162,4325,4327,4328,4329,3189,4330,4331,4332,3153,3156,3361,3363,3125,3128] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [3087,4733,4753,4750,144,145,146,1547,1548,4929,4934,4927,4720,4722,4724,4726,297,3098,3100,3073,3078,3085,3083,3086,244,246,247,248,249,250,251,203,3112,245,3105,3106,3108,3110] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [1734,1735,1737,1830,1724,1850,1852,1829,1833,1835,451,453,455,1498,484,1500,1503,483,1764,1766,2687,2689,2666,2668,1828] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [1483,1500,99,101,1501,1503,505,507,1310,1312,482,483,502,1329,503,1852,479,1481,1482,98] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [4357,4359,3229,3227,4369,4371,3633,3188,4101,4100] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [2766,2250,2678,2247,2225,2762,2764,2765,2252,2679,2624,2632,2635,2789,2791,2794,2235,2233,2234,2230,2763] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [4410,4413,4765,4407,4469,4487,4488,4481,4408,4438,4435,4436,4443,3025,3037,3038,3040,3048,3017,4770,4778,4755,4759,4757,4761] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [806,999,1001,1271,1152,1131,749,746,1276,987,1132,769,755,766,770,747,724,1272] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [4269,2864,4558,4556,4557,2918,4592,2878,2886,2869,2874,2879,2884,4571,4572,4573,4267,4590] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
