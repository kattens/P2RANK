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

load "data/3NIE.pdb", protein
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

load "data/3NIE.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [835,837,838,839,874,875,876,877,840,3069,3071,3072,3076,3077,3060,3061,3062,3066,3067,3123,3105,3122,3124,1827,1377,1381,1382,1383,1405,1407,1418,1419,1148,1164,1163,3768,3769,3771,186,1838,3734,3735,3716,3717,3718,3732,3733,3743,3064,3222,3692,3696,3708,4090,4091,3695,3705,3706,3678,1368,1369,1826,1836,1371,197,198,1366,3755,3756,4632,4631,4616,861,862,1629,848,849,175,169,172,796,178,181,184,189,214,213,232,330,233,1178,190,191,193,1149,1165,1166,1279,199,203,206,208,211,1277,1278,1276,212,346,347,497,778,460,1300,1301,1275,800,823,1174,1175,1177,1200,1199,797,783,1271,4253,4254,4255,4703,4713,4714,4715,4268,4704,1778,4292,1779,3080,3081,3082,3083,3084,3088,3089,1739,4069,4056,3102,3238,3094,3239,4172,3673,4173,1406,1813,1817,1822,1821,4515,4293,4304,4305,4655,4062,4063,4067,4068,4071,4074,4166,1835,1837,4656,1753,1754,4251,4257,4261,4263,4266,4252,4057,3097,3099,3100,3355,3392,3353,4187,4174,4040,4186,4699,4694,4690,4269,4055,4039,4170,4195,4196,4190] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.416,0.278,0.702]
select surf_pocket2, protein and id [815,851,854,857,1208,884,856,898,814,1211,1212,1218,806,1206,899,2935,918,951,952,953,1220,1235,984] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.878]
select surf_pocket3, protein and id [3870,3904,3905,3906,5385,5387,5413,4124,4120,4122,4135,5409,5410,5416,5420,5411,3470,3471,3481,3483,3485,3929,3894,3896,3897] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.380]
select surf_pocket4, protein and id [1490,2036,2037,1502,1505,1508,1449,1444,1445,1451,2378,1448,2382,1489,2362,2368,1475,2043,2035,2010] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.620,0.361]
select surf_pocket5, protein and id [4337,5209,5229,5225,5238,5218,5222,5224,4330,4331,4334,4361,4966,5215,5216,4890,4905,4902,4378,4939,4898,4896,4897,4932] 
set surface_color,  pcol5, surf_pocket5 
   

deselect

orient
