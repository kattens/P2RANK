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

load "data/A0A060DCC5", protein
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

load "data/A0A060DCC5_points.pdb.gz", points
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
select surf_pocket1, protein and id [116,117,121,124,125,358,360,316,317,320,322,1361,876,878,868,872,905,907,866,867,869,348,353,345,347,343,344,350,1610,1609,1364,1349,1392,874,877,1357,1390,850,1358,1380,871,853,870,111,1367,1370,1372,1373,1036,1039,112,114,463,464,465,466,1000,915,975,1352,359,433,434,462,913,914,906,908,909,922,904,425,426,1528,459,461,470,944,946,947,948,950] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [4346,3195,3196,4366,3603,4108,4109,4097,3237,3601,3379,3383,3384,4332,4312,4258,4347,4290,4308,4310,3363,3368,3367,3369,3364,4334,3169,4335,4336,4337,4338,4339,3160,3163,3370,4076,4079,4084,4099,2893,2896,4578,4576,2924,4275,4276,4286,4579,4580,4274,2891,2892,2871,2876,2925,2881,2886,3405,3406,4597,4599,2885,4088,4094,4563,4564,4565,4561,4270,3133,3132,3135] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [1760,1761,1832,2705,2708,2704,2707,1539,1818,1819,1825,1830,1551,1817,1812,3055,3059,3094,1553,1554,1813,1815,1816,2714,2715,3046,3050,3052,3092,1555,296,256,297,285,244,267,1715,1718,1719,1535,1739,1740,2724,3095,3101,3077,2706,2716,2719,2717,2712,3067,2734,2736,2656,2655,1716,2733,2764,4677,4698,2621,4686,4692,4694] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [1490,1859,1488,1507,1510,489,488,1336,484,487,512,507,510,1489,98,101,1318,1319,508,1317] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [3195,4364,4366,4107,4108,3234,3236,3203,4376,4378,3640] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [1731,1859,2673,2675,1857,1507,1510,489,488,1744,1837,2694,2696,453,455] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [1006,1008,811,1278,1279,729,1161,754,1139,751,1283,771,774,765,752,739] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [3243,3245,3827,4402,4436,3244,3861,3828,4424,4456,4428] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [451,1840,1842,453,455,1744,1771,1773] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [960,889,1115,1133,1134,885,930,1113,1117,1103,898,1070] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
