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

load "data/A0A060DBR7", protein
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

load "data/A0A060DBR7_points.pdb.gz", points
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
select surf_pocket1, protein and id [1342,462,464,466,968,1345,898,900,897,902,870,901,906,908,939,940,907,937,117,121,111,116,112,114,463,465,459,461,470,353,360,358,359,899,915,941,943,124,425,426,1521,434,433,1383,320,316,1602,1354,1357,866,867,871,861,863,1603,862,864,865,1350,1385,845,869,1351,1373,848,851,1363,1365,1366,1032,1029,317,322,344,345,347,348,350,343,125] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [4339,4090,4092,4102,4251,4268,4305,4340,4077,3596,4081,4087,4099,4072,3376,3594,3372,3377,4279,4301,4303,4590,4283,3357,3360,3362,3398,3399,2886,2889,4592,4269,4325,3162,4327,4328,4329,4330,4331,4332,3187,3188,3189,3361,3363,3128,3156,3153,3126,4357,4359,4369,4371,3229,3227,3633,3196] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [4750,3073,1547,4927,4929,4934,146,4723,3087,3083,3085,4720,4722,4724,4726,1548,296,144,297,246,247,248,229,250,251,233,249,203,245,244,4733,4753,3086,3078,3100,3105,3106,3108,3110] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [98,101,1310,1312,1481,1482,1483,1473,505,507,483,1500,1501,1503,1852] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [1830,1724,2666,2687,2689,1850,1852,2668,455,453,484,1498,1500,1737] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [806,987,1001,999,724,734,746,748,749,769,995,1132,750,1154,1271] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [4558,2864,4554,4556,4557,4269,4569,2917,2918,2878,2885,2886,2889,4592,2874,4571,4572,4573,4267] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [4481,4443,4479,4480,4413,4407,4408,4410,4487,4469,4488,4435,4436,4438,3017,4765,4770,4774,4778,4782,4784] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [953,878,882,921,923,1126,1096,1108,1110,1106,1127,891,1063,1064] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
