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

load "data/A0A060D6A2", protein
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

load "data/A0A060D6A2_points.pdb.gz", points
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
select surf_pocket1, protein and id [111,116,117,121,1342,1385,320,1350,1351,1383,897,901,861,863,866,867,869,870,871,898,900,1341,1347,845,848,851,124,125,360,317,359,899,348,353,358,345,343,344,350,1521,1602,1354,862,864,865,1603,1357,1360,1363,1366,316,1373,1365,322,461,463,465,466,459,462,464,470,1345,993,112,114,902,906,907,908,968,937,939,940,425,426,433,434,943,915,941] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [4590,4283,4301,4303,3360,3362,3398,3399,3188,3230,4102,3596,4101,3372,3376,3594,4072,4090,4092,3377,4069,4572,4573,4339,4279,4305,4340,4251,4268,2878,2886,4592,2889,4071,4263,4269,4325,3162,3125,3126,4327,4329,4330,4331,4332,3128,3189,3156,3153,3361,3363] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [245,4725,246,3086,4724,4726,244,248,250,247,251,144,249,283,285,286,203,233,3087,4733,3083,3085,4750,4753,1547,1548,146,4922,4723,4720,4722,296,297,3078,3100,3105,3106,3108,3110] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [3229,4357,4359,3227,4369,4371,3196,3633,3188,4100,4101] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [1850,1852,1724,2666,2687,2689,2668,453,455,484,483,1500,1503,1830,1734,1735,1737,1829,1828] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [1852,1483,483,1500,1503,505,1312,101,1311,1474,507,1481,1473] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [2505,2633,2635,2791,2794,2198,2199,2789,2763,2235,2224,2225,2227,2678,2679,2631,2632,2762,2764,2765,2766] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [987,1001,746,749,806,999,1131,1132,724,734,1000,1152,1154,1271,1276,1272,766,769,771,747] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [4569,2917,2918,2878,2885,2886,4592,2869,2874,2879,2884,4556,4558,2864,4554,4557,4269,4571,4572,4573,4267,4590] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
