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

load "data/1NHG.pdb", protein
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

load "data/1NHG.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [1356,1357,1364,106,970,968,981,982,983,1501,1748,1500,1020,986,992,1760,1762,1763,1764,1765,984,985,990,1161,1164,265,266,268,270,271,272,273,269,267,966,967,979,57,971,972,974,975,977,978,590,574,584,586,570,596,103,111,115,96,99,1747,78,75,1753,1755,77,79,58,59,60,61,252,62,63,68,69,261,294,295,1454,1475,1019,1021,1718,108,1376,1723,1724,3679,1720,1726,1729,3645,3654,1769,1787,1789,1766,1714,1378,1373,1375,1452,1372,1374] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [3555,3556,3557,3561,3563,3564,3572,3522,1916,3172,3521,3165,3163,3164,3171,3573,3574,3577,3570,3571,3589,3597,3180,3181,3182,3183,3184,3186,3308,3262,3260,3595,2829,3185,4128,1886,1903,1904,1879,1883,1887,1867,1870,1876,1877,1907,1914,1919,2778,3537,4137,3534,4162,3526,3525,3528,3531,2781,2787,2791,2790,2793,2796,2797,2798,2799,2081,3281,2827,2828,2794,2800,2404,2969,2080,3309,3283,2775,2776,2779,2780,1865,1866,2384,2398,2783,2786,2785,2378,2392,2394,2382,2103,2073,2074,2075,2076,2077,2078,2079,2102] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [4033,4027,4051,1439,4052,4080,4081,4059,3707,3670,3676,3702,3704,3672,3673,3678,3714,4030,3705,3703,3706,4032,4026,4007,4028,4031,1413,1378,1430,1431,1432,3644,1427,1384,1385,1387,1389,1414,1422,1415,1716,1725,1376,1723,1724,3679,4011,1713,4008] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [4188,4190,4186,4189,4518,4534,4535,4542,4159,4153,4155,4156,4184,4187,4513,3524,3532,3533,4161,4162,4491,4494,4510,4516,4511,4514,3195,3221,3222,3230,3239,3238,3240,4127,3244,3192,3184,3186,3521,3197] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [2404,2972,2080,2516,2487,2490,2492,2415,2393,2548,2414,2546,2514,2515,2077,2095,2392] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [1164,272,269,287,607,684,738,740,584,585,596] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [1891,4289,4304,4293,4298,4305,4290,4291,4292,1931,1962,2241,1960,2242,2244,1929] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [3983,4359,4368,4432,4337,4466,4357,3885,3982,3984,3874,3876,3949] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [3810,3815,1732,3816,3821,3822,3806,3809,83,121,123,154,434,436] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
