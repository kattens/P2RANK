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

load "data/A7UD79", protein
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

load "data/A7UD79_points.pdb.gz", points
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
select surf_pocket1, protein and id [121,124,425,426,434,111,116,117,1348,1347,461,463,465,466,360,1351,873,875,876,914,345,906,903,905,907,908,912,112,114,358,359,347,348,353,1356,1357,1360,1608,865,868,870,871,1609,872,877,1363,320,316,319,1389,851,854,1035,1379,857,1369,1038,315,317,321,322,342,343,344,350,125,1371,1372,921,945,946,947,913,943,459,462,431,470,464,999,974,474,949,433] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.310,0.702]
select surf_pocket2, protein and id [3405,5047,4077,4078,3404,4579,4596,4598,4275,4578,4272,4274,4096,4098,4269,4273,2880,2884,2890,2891,2892,2895,2901,2923,2924,2875,2885,2870,4562,4564,4560,4563,4331,3195,4333,4282,4285,4311,4257,4107,4345,4346,3602,3194,3235,3382,3600,3377,3378,3383,3366,5040,5041,5042,4289,4305,4308,4335,4337,4338,3367,3369,3368,4309] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.498,0.361,0.902]
select surf_pocket3, protein and id [1488,1489,1858,1506,1509,489,98,101,1317,1335,1480,80,2674,488,508,509,510,511,513,1318,485,490] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.525,0.278,0.702]
select surf_pocket4, protein and id [451,453,490,1772,2693,2695,1743,1836,1730,1856,1858,1835,1839,1506,455,2672] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.851,0.361,0.902]
select surf_pocket5, protein and id [4335,4337,4338,3367,3369,3363,3368,4309,5042,4305,4308,3131,4336,3134] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.600]
select surf_pocket6, protein and id [2633,2684,2795,2797,2203,2205,2685,2638,2204,2202,2770,2772,2766,2768,2769,2771,2233,2234,2212,2199,2214,2652] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.596]
select surf_pocket7, protein and id [3195,4365,4107,4345,4106,3194,3235,4377,3166,3196,3197,3199,3202] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.325]
select surf_pocket8, protein and id [4416,4419,4493,4494,4485,4487,4413,4414,4790,4449,4486,3031,3023,4767,4761,4763,4771,4789,4784,3044,3043,4765] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.478,0.361]
select surf_pocket9, protein and id [3249,3648,3661,3660,3767,3769,3771,3810,4854,4855,4856,3651,3246,3241] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.510,0.278]
select surf_pocket10, protein and id [812,1005,1006,1007,1282,1271,1277,1278,1160,752,754,755,729,731,730,1158,1139,1140,1141,781,784,1265] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.831,0.361]
select surf_pocket11, protein and id [897,899,1069,1070,1102,1112,1114,1116,884,888,959,957,927,928,929,1132,1133] 
set surface_color,  pcol11, surf_pocket11 
   

deselect

orient
