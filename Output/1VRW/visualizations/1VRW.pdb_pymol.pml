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

load "data/1VRW.pdb", protein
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

load "data/1VRW.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [3261,3267,3270,3271,3276,3279,3273,3278,2560,2561,2883,2884,3448,3449,3451,3452,2996,2972,2967,2970,3280,3761,3307,3308,3292,3789,3262,3788,3763,2346,2553,2554,2348,2349,2350,2556,2558,2559,2582,2575,2345,2347,3255,3256,3259,3263,3266,3260,3265,2858,2872,2874,2878,2555,2873,3028,2862,2864,2557,2895,3026,2995,2994,2384,2383,4017,4036,4035,4052,2365,2366,2367,4037,4041,4043,3641,3646,2387,3258,3644,3645,3652,2394,2396,4002,4006,4014,2356,2357,2399,2359,2360,2363,4054,4053,4049,4050,4051,4069,4008,4057,4132,4123,3742,3740,4075,4077,3309,4001,3662,3661,3663,3664,3665,3666,3651,3660,4011] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [1501,979,982,983,984,967,1764,971,972,973,975,974,977,1474,1475,1500,1160,985,992,988,989,990,991,1004,1357,978,270,272,576,584,586,590,596,585,607,684,267,269,738,740,1161,1164,1163,1753,1755,1756,1757,77,78,79,69,71,115,970,968,59,61,68,75,57,58,60,62,63,265,266,268,271,273,294,295,287,574,709,1766,1760,1761,1762,1763,1765,1769,99,1747,1748,1714,103,106,108,96,1720,1726,1729,1730,1844,1723,1724,1452,1454,1787,1789,1021,1780,1364,1372,1363,1378,1835,1374] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [4012,4505,4506,4508,4181,4183,4509,4154,4157,4513,4529,4530,4537,4184,4185,4150,4486,4013,3710,3715,3718,3719,3727,4001,3672,3664,3666,3675,3677,3702,4489,4122,3724,4004] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [2223,2217,2242,2241,1896,1897,1862,2270,2271,2249,1422,1439,1869,1866,1892,1860,1863,2222,2197,1904,2218,2220,1895,2221,1893,1376,1378,1432,1834,2201,1713,2198,1384,1385,1725,1724,1387,1389,1414,1415,1430,1431,1436,1427] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [4287,4281,4284,4288,4286,2442,2724,4299,4300,2371,2723,2409,2722,4292,4293,2378,4020,4021] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [1388,1408,1527,1406,1407,4445,4446,4447,4448,4451,4452,2182,2184,2185,2228,2163,2164,2165,2166,4438,3844] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [527,333,334,366,409,127] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [3114,2915,3079,3063,3055,3058,3021,3049,2914,2938,2939,2978,2976,2981,2912,3089,3081] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [2064,4352,4354,4332,4363,4427,2173,2174] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
