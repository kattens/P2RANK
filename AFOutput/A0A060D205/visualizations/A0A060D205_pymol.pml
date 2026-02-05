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

load "data/A0A060D205", protein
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

load "data/A0A060D205_points.pdb.gz", points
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
select surf_pocket1, protein and id [124,358,359,121,125,360,904,906,908,353,866,872,878,907,868,116,1392,1349,1357,1390,850,853,871,111,465,466,1352,975,915,433,434,909,922,948,913,914,944,426,430,461,462,463,464,1358,1361,1364,1367,1373,864,867,869,870,317,322,343,344,1609,1610,316,320,1380,1370,1372,856,1036,1039,1410,431,470,1000,946,947,473,950] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [4336,4286,4290,4308,4310,4312,3194,3195,3237,3368,3379,3383,3384,3367,3369,4346,4106,4108,4109,4258,4094,4097,4275,4088,4347,3236,3601,3603,4099,4079,2893,2896,4580,4597,4599,3405,3406,4084,4270,4276,4332,4334,3169,3133,4335,4337,4338,4339,3196,3160,3163,3370,4376,4378,3203,3640,4364,4366] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [1731,1490,1859,2675,1727,1505,1507,1510,1857,101,1508,1318,488,489,1336,99,1317,2153,1837,1836,1840,451,453,455,80,1480,1481,1771,2139,526,1319,2141,2142,2143,2145,487,507,508,509,510,512,1310,2118,2119,554,2134,2136,549,590,592,1308,591,2120,2122,552,2121,2152,2138,2140,2151,2147,480,482,483,484,2175,2178,1750,2186,1773,2179] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [246,248,250,251,247,249,144,145,146,4729,4730,4731,4733,296,297,203,4740,3094,3090,3092,4727,4757,4759,4760,1553,1554,1555,1552,3080,3085,3107,3113,3115,3117,3093] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [1752,1754,2226,2227,2185,1770,1768,3012,3015,4508,3019,3039,2211,2210,1753,1759,2712,2714,3051,3054,2995,2710,2744,2996] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [4456,4428,4424,4454,4457,3861,3860,3245,4436,3827,4402,3244,3828,3826,3242,3652,3829,3830] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [1006,1008,774,776,1279,1283,739,1142,771,751,752,754,729,811,775,1159,1278,1139] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [2892,2893,4576,4578,2925,2924,4579,4580,2885,4599,2876,2881,2886,2891,4563,4565,2871,4564,4276] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [885,889,1115,898,900,1070,1071,1117,1103,1113,1133,1134,960,928,930] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [1806,1546,1580,373,371,403,1808,1790,1791,395] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
