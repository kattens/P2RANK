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

load "data/A0A060DBQ7", protein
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

load "data/A0A060DBQ7_points.pdb.gz", points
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
select surf_pocket1, protein and id [466,902,906,907,908,1345,462,464,968,898,1342,870,900,897,901,461,463,465,121,111,116,1602,1350,1351,1354,1383,1357,1385,320,869,871,863,866,867,859,861,862,864,865,1366,1373,845,848,851,1363,1365,470,993,939,940,937,359,433,434,432,358,360,899,914,915,941,943,426,124,386,353,317,322,350,345,347,348,342,343,344,346,125,316,1603] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [4305,3360,4303,3376,3372,3377,4279,4283,4301,3189,3361,3363,3188,3362,4325,4327,4328,4329,4331,4332,4340,4090,4102,4251,3596,4100,4101,3594,3229,3227,4369,4371,3633,4339,3230,4092,4268,4087,4072,4263,4267,4269,4081,4077,4069,4558,4569,4571,4572,4573,4556,4554,3398,3399,4590,4592,2884,2885,2886,2889,2874,2917,2878,2869,2879,2918,2864,4557,3126,4330,3162,3153,3156,4357,3196] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [3087,4732,4749,4752,1547,1548,4725,4719,4721,4723,297,144,146,3073,247,249,246,248,250,251,203,245,244,3098,3105,3106,3108,3110,3078,3100,3083,3085,3086] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [2687,2689,2668,484,1830,1850,1852,455,1828,1498,1500,1503,453,483,1724,2666,1737,1829,1734,1735] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [507,505,1312,1310,1481,101,1329,97,99,1473,1474,1483,1852,1500,1501,1503,483] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [2789,2635,2679,2791,2794,2224,2225,2226,2228,2766,2762,2764,2252,2763,2250,2251,2678,2632,2240] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [4766,4772,3171,4898,4873,3170,3205,4384,4420,4421] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
