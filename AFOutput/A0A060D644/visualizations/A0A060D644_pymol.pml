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

load "data/A0A060D644", protein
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

load "data/A0A060D644_points.pdb.gz", points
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
select surf_pocket1, protein and id [360,111,1345,125,317,1342,1350,1383,1385,1521,124,112,121,117,116,870,848,867,869,871,897,899,900,901,344,345,898,845,862,865,1351,1354,1357,1366,1363,320,316,319,343,864,1602,1603,1373,851,1029,1032,1365,358,359,353,347,348,350,322,433,434,908,464,968,906,902,907,915,937,939,940,943,941,463,465,466,459,461,462,470,425,426] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [4279,4283,3399,3360,4299,3376,3377,4325,3188,3189,4329,4331,3361,3363,3362,4298,4304,4305,4339,4251,4340,4268,4101,4102,4087,4090,4092,3596,4081,3594,4558,4569,4571,4556,4267,4572,4573,4269,4077,4071,4263,4554,4072,2889,2917,4590,4592,2878,2885,2886,2918,2874,2864,4557,4359,4327,4328] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [3085,3086,4737,4754,4756,4757,3083,3087,3073,1547,1548,144,145,146,4724,4726,4727,4728,4730,297,296,229,246,248,250,247,249,251,3110,244,245,3078,3100,3105,3106,3108] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [3238,4395,4421,3237,3821,3645,3820,3819,3854,4429,4416,4417,4418,4447,4449,4450,4819] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [1500,1501,1503,483,99,1329,1310,1311,1312,505,507,1852,1481,98,101,1473,1482,1483] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [1737,1852,2666,1498,453,455,484,2668,1500,1503,2689,2687,1830,1724,1850] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [1276,1272,1271,724,746,749,1152,1154,766,770,734,755,747,806,769,1001,999,1132] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [2766,2763,2624,2789,2762,2764,2791,2794,2505,2224,2197,2199,2193,2227,2208,2629,2634,2635,2225,2235,2833,2834,2503,2678,2679] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [4369,4371,4100,4101,3229,4339,3188,3189,3160,3193,4357,4359,3196] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [878,882,953,891,1096,1108,1110,1063,1064,1126,1106,1127,921,923] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
