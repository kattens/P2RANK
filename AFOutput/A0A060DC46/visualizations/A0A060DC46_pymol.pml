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

load "data/A0A060DC46", protein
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

load "data/A0A060DC46_points.pdb.gz", points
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
select surf_pocket1, protein and id [316,317,322,360,1349,1361,878,343,344,907,872,868,866,867,869,906,904,908,121,125,320,116,1390,124,111,1357,1392,877,1358,1380,850,853,856,864,870,1036,1039,353,358,359,1364,1367,1373,1609,1610,1370,1372,1410,909,913,914,915,975,944,463,465,466,461,462,464,470,974,1352,1000,434,921,922,432,433,947,948,949,950,951,946,426,386] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [3367,3379,3383,3384,3405,3406,4079,4075,4286,4290,4305,4311,4312,4597,4276,4109,4258,4097,4099,4274,4275,4270,3601,3603,4076,4578,4579,4580,2924,2925,2881,2885,4599,2891,2892,2893,2896,2876,2886,4563,4565,2871,4564,4561,3169,3196,3132,3133,3135,3160,3368,3370,3369,4332,4334,4335,4336,4337,4338,4339,3195,4108,3237,4346,4347] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [4740,4757,4760,1553,1554,1555,144,146,1552,3090,3085,3094,3113,3080,3092,3093,4727,4729,4730,4731,4733,296,297,246,248,250,3115,247,249,251,203,3117,3119,3107] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [1505,1857,451,453,455,489,1731,2673,2696,1859,1507,1510,2675,1741,1742,1744,1835,1836,1837,1840,1842,2694,1771,1773] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [1507,1510,1319,1336,1508,1317,510,512,1490,1859,101,1480,1481] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [3203,3236,4108,4364,4366,4107,4376,4378,3640,3234,3196] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [1138,1139,1159,1161,751,754,728,730,1006,1008,1278,1279,1266,752,729,1282,1283,1285,811,774,760,771] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [4428,3245,3244,4456,4436,3861,3243,3828,3827] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [898,1070,1071,900,885,1117,1113,1115,1133,1134,1103,889,928,929,930,960] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
