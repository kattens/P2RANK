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

load "data/A0A060DAY7", protein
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

load "data/A0A060DAY7_points.pdb.gz", points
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
select surf_pocket1, protein and id [358,360,1342,315,317,322,353,320,1383,1351,1385,871,316,321,319,1354,1602,870,898,900,867,869,862,864,865,348,350,343,344,345,347,124,111,125,116,117,121,1347,845,848,1350,859,1029,1032,1373,851,1357,1603,1360,1363,1366,1365,359,433,434,1343,1345,968,993,915,897,899,902,906,914,943,907,937,939,941,908,425,426,432,459,461,462,1521,450,112,114,463,465,466,464,386,940,470,472] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [1724,1850,1481,1482,1483,1852,2123,2126,1500,1503,98,1312,1729,1734,1830,1735,1737,1740,1833,1835,478,479,482,483,484,101,1310,1329,1311,415,444,445,447,451,453,455,1303,80,81,585,586,587,1474,1743,1763,1764,1766,417,1473,2142,2144,2145,2124,2127,2128,2139,476,475,477,502,504,506,505,508,549,507,521,547,544,1301,545,2168,2146,2691,1726,2666,2667,2668,2670,1731,2687,2689,2119,2121,2111,2112,2117,2113,2114,2115] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [4279,4283,4590,4592,4072,3376,3398,3399,3372,3377,3360,4303,2886,2889,4071,4087,4090,4092,4251,4268,4269,3594,3596,4077,4325,4327,3162,4328,4329,4330,4331,4332,4305,4301,3188,3189,3153,3156,3361,3363,3362,4371,4100,4101,4102,4339,4340,3633,3229,3227,4357,4359,3196,3126] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [4747,4750,4753,146,1547,1548,145,4723,4720,4722,4724,4726,4733,297,296,144,248,250,251,203,249,244,245,246,247,3100,3105,3106,3108,3110,3083,3085,3086,3087,3078] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [2707,2705,2989,2209,2211,3008,3005,1747,1746,4501,2179,2176,2178,3012,1745,1763,1752,1761,3032,2737] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [4767,4773,4899,4874,4785,3170,3171,4420,4421,4384,3205] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [2864,4554,4556,4557,4558,4572,4267,4269,2874,2885,2878,2886,2889,2917,2918,4573,4592] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [1096,1106,1108,1110,1126,1127,953,878,882,951,921,922,923,1063,1064,891] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
