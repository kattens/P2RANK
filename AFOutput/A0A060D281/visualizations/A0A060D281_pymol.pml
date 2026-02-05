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

load "data/A0A060D281", protein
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

load "data/A0A060D281_points.pdb.gz", points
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
select surf_pocket1, protein and id [908,1345,1342,845,867,869,871,124,425,434,459,461,464,111,112,463,465,466,117,121,125,116,1385,899,915,897,901,902,906,907,345,898,900,863,870,848,861,866,1521,114,358,359,360,344,347,348,350,353,426,433,317,316,320,1602,1603,1357,862,864,1350,1383,1351,1354,1363,1373,851,859,865,1032,1029,322,343,1366,1365,430,431,462,470,993,968,941,943,940,937,939] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [4279,4590,4592,3377,4071,3398,3399,4090,4092,4263,4267,4268,4269,4087,4077,4081,4558,4569,4571,4573,4572,2878,2884,2885,2886,2889,2874,2918,2869,2879,4556,2864,4557,4369,4371,4325,4339,4101,4251,4340,4305,3633,3188,3189,3229,3227,3594,3596,3372,3376,4300,4327,4328,4329,4283,4298,4299,4304,3361,3363,3360,3362,3196,3162,4357,4359,4330] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [2133,2668,1311,1312,479,482,483,1310,2144,2146,453,451,475,478,484,2115,2113,2114,1303,585,586,587,2127,2132,2135,2125,2129,507,508,510,504,505,477,547,549,521,544,545,1301,2171,476,1481,101,97,99,1329,1473,1474,80,1483,1852,1720,455,1498,1500,1501,1503] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [4720,4724,244,246,247,248,250,251,249,4936,4938,285,144,4942,4723,4725,4722,4726,296,297,283,286,229,245,3083,3086,3078,3100,3105,3106,3108,3110,3112,3087,4733,3085,4753,1548,4750,4752,4923,3073] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [2145,444,445,447,2172,440,442,2169,2179,2167,2168,2143,1743,1763,1766,2207,2209,1835,415,417,1833,1737] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [1135,759,766,769,746,755,747,765,806,1133,749,1134,1152,723,724,999,1001,1271,1276,1272,987,1132,995] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [1745,1763,2178,1746,1747,1752,1761,3044,3005,3008,3012,3047,3032,2684,2737,2988,2989,4501,2707,2703,2705] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [2207,2209,417,2211,1763,1766,1761,2172,2169,2174,2179,2167,2173,3034,2203,2205,2206,2208] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [921,923,891,953,878,882,1096,1106,1108,1110,1063,1064,1126,1127] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
