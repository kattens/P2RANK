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

load "data/O96935", protein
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

load "data/O96935_points.pdb.gz", points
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
select surf_pocket1, protein and id [4386,4387,4388,4389,4423,3910,3912,3913,4390,3943,3947,3969,3934,3937,3970,3976,3977,4415,6740,4712,4699,4701,4704,4006,4007,3718,3723,3727,3713,3715,3719,3720,4656,4657,4658,4659,4660,4661,4662,4664,3744,2576,3734,2573,2575,3717,8457,2574,2579,4626,4630,4231,4232,4696,4711,4698,4262,4205,3994,3995,3996,3997,3998,4391,4392,4363,4394,4398,4364,4261,4270,4293,4295,4197,7304,4354,4356,4355,4358,7279,7305,3935,7240,7267,4327,3899,7242,7271,6684,6691,6693,6694,6696,6717,6683,6715,3897,3898,3903,3904,3906,4359,4360,4365] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.349,0.702]
select surf_pocket2, protein and id [1608,1610,4601,4603,4608,2590,2612,2616,2677,2012,2225,2227,2000,2001,1587,1589,1609,2215,4620,2589,4617,2583,4612,4616,4631,4632,2584,1652,1654,1658,4127,4155,1651,4600,1604,2684,2687,2688,2691,1645,1647,1663,1668,1671,1667,2671,4125,4138,2698] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.404,0.361,0.902]
select surf_pocket3, protein and id [4278,4792,4793,4794,4274,4830,4825,3554,3556,4766,5966,4800,5958,4763,4801,4304,4275,815,817,5746,814,822,831,5747,827,829,832,836,838,5956,5965,6175,4299] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.416,0.278,0.702]
select surf_pocket4, protein and id [4526,8474,8475,8478,8814,8816,8477,8472,8482,8484,4638,4666,4670,4635,4657,4523,4454,4492,4672,8535,8503,8505,8506,8507,8508,8481,8480,4641] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.663,0.361,0.902]
select surf_pocket5, protein and id [6021,6030,6803,6805,6807,6318,6281,6283,6017,6008,6230,6257,6026,6034,6285,6253,6254,6289,6101,6255,6286,6287] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.616,0.278,0.702]
select surf_pocket6, protein and id [5300,5498,5501,5502,5503,5282,5495,5301,6014,4497,5275,5278,4504,4502,5484,5493,4506,6820,8574,8572,8562,4505,8564,6793] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.878]
select surf_pocket7, protein and id [6210,6645,6638,6640,6642,803,6631,6138,6594,6629,6637,6619,6583,6180,4351,6206,6664,6665,6662,4350,6159,6167,801] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.584]
select surf_pocket8, protein and id [7361,7329,7590,7359,7609,7611,7617,7610,7586,3894,7591,7894,7579,7580,7581,7585,7918,7913,7915,7912] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.620]
select surf_pocket9, protein and id [8148,3911,3909,7885,7886,7887,8124,8146,7855,3827,3817,3819,3820,3821,8123,7847,3943,3944,3947,3942,8127,8147,8150,8151,8154,8125,3720,3807,3716,8185] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.380]
select surf_pocket10, protein and id [6902,6942,6938,6940,6944,7390,7391,7362,7369,7387,7389,6879,6898,6909,6936,7361,7358,7359,6903] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.361]
select surf_pocket11, protein and id [8062,7838,8133,8134,7807,7809,7811,7812,7814,7785,8063,8108,8111,2516,3691,8095,8135,8093,8069] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.380,0.278]
select surf_pocket12, protein and id [4614,4616,4631,4632,4633,8778,8446,8448,8449,2584,2588,2468,2469,2624,2627,2453,2011,2012,8769,2590,2213,2214,2215] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.620,0.361]
select surf_pocket13, protein and id [3489,3490,3491,3436,3437,7225,7243,7245,4317,4318] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.584,0.278]
select surf_pocket14, protein and id [6745,8213,8209,6874,8234,6836,8278,8219,6755,6756,6746,6788,8543,8510,8512] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.878,0.361]
select surf_pocket15, protein and id [6371,6373,6466,6464,6481,6396,6887,6369] 
set surface_color,  pcol15, surf_pocket15 
   

deselect

orient
