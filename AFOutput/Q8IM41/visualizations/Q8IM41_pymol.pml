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

load "data/Q8IM41", protein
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

load "data/Q8IM41_points.pdb.gz", points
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
select surf_pocket1, protein and id [4978,5121,1400,1806,1384,4996,1399,1401,5120,1817,1819,1839,1840,1767,3522,3524,3525,5119,5040,5043,5047,5048,5063,1251,3521,3512,3514,731,683,684,685,734,1254,4990] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.353,0.702]
select surf_pocket2, protein and id [1639,1962,3997,3999,4000,2656,2660,2636,2637,2670,2667,2669,5619,5621,4055,4037,4038,4045,4033,4041,2697,1645,1646,1635,1637,2601,5591,1647,5565,5596,2624,5595,2598,2630,2632,2638,1597,1598,3966] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.388,0.361,0.902]
select surf_pocket3, protein and id [72,74,66,68,69,70,71,849,851,1241,1242,658,660,759,675,1223,674,676,846,847,848,1224,33,385,386,384,406,409,1213,1222] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.396,0.278,0.702]
select surf_pocket4, protein and id [6352,6354,6398,6451,8174,8167,8168,8227,8231,8233,8229,8230,8232,8234,6353,8212,8205] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.631,0.361,0.902]
select surf_pocket5, protein and id [59,57,58,60,62,72,74,673,759,675,674,676,429,432,693,738,740,14,17,18,20,55,31,33,5,10,21,430,401,404,406,409,403,405,691] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.584,0.278,0.702]
select surf_pocket6, protein and id [1344,1871,1872,1873,1869,1879,1880,2474,1898,5437,5439,5387,5438,5413,1720,1877,1868,5347,5341,5415,5342,5354,5351,5353,2471] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.875,0.361,0.902]
select surf_pocket7, protein and id [291,293,294,295,296,297,613,616,623,270,5392,5393,5412,5414,614,615,269,258,5407,5409,5417,5420] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.627]
select surf_pocket8, protein and id [8368,6606,6607,8382,8383,8707,6642,6644,6575,6576,7875,7846,7848,7849,7850,7847,8724,8407,8408,8380] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.682]
select surf_pocket9, protein and id [5631,5633,5636,5619,5621,4039,2656,2660,2670,2667,2685,2657,2696,2697,2699,4055,4058,4038,5591,5595,5616,5624,5662,5664,4040] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.439]
select surf_pocket10, protein and id [8228,8247,8231,8233,8229,8230,8232,8234,6353,6349,6350,6352,6354,6396,6398,6351,6376,6394,6345,6348] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.439]
select surf_pocket11, protein and id [6596,6857,6901,6903,7842,7866,7868,6872,6635,7798,7792,7822,7789,7815,7818,6912,7793,6885,6905,6910,6869,7819,7841,7840] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.310,0.278]
select surf_pocket12, protein and id [4701,4700,3582,3583,3584,8217,8620,8622,8624,8221,8223,8315,8216] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.522,0.361]
select surf_pocket13, protein and id [5034,5039,5043,5044,5047,5050,5048,3498,3503,3510,3513,3517,3521,3512,3514,3508,714,731,730,450,5029,3522,3524,3526] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.502,0.278]
select surf_pocket14, protein and id [4136,3815,4140,3845,3844,3847,1430,1433,1435,1434,1457,1458,4129,4131,4133,1418,3803,3806] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.765,0.361]
select surf_pocket15, protein and id [1897,1895,2283,1906,2284,2311,2452,2453,2269,2271,2451,2237,1904,1893,1900,1899,2241,2239,1896,2429] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.690,0.278]
select surf_pocket16, protein and id [4664,4700,4662,8607,8612,8615,8617,8485,8488,8620,8622,8605,8618,8662] 
set surface_color,  pcol16, surf_pocket16 
   

deselect

orient
