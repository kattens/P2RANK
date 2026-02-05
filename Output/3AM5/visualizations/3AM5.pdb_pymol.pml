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

load "data/3AM5.pdb", protein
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

load "data/3AM5.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [3586,3588,2338,2342,2350,2297,2298,3185,3186,3188,3973,2354,2299,2300,3601,3602,3604,3729,3730,3990,3991,3681,3683,3989,4014,4012,3238,3239,3606,2318,3974,3978,2317,2308,2314,2301,2302,2307,2310,3988,4006,3592,3593,2335,2334,3972,3994,3943,2345,2347,3605,3942,3947,3603,3949,3952,3958,4053,3607,4044,2296,2792,2806,2808,3200,3206,3208,3386,3388,2796,2538,2539,2509,2510,2511,2512,2513,2514,2515,2516,2517,3203,3204,3209,3210,3189,3190,3191,3193,3195,3196,2812,3197,3383,3201,3704,3384,3702,2818] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [1744,1722,1723,1737,1740,1741,1735,1739,1738,1728,1729,1730,1731,103,106,108,111,1338,99,96,78,79,1431,1433,1453,1454,1756,1762,1764,1003,1004,1343,1351,1335,1336,1480,1479,953,951,57,58,59,954,955,958,961,276,277,279,282,284,272,280,278,579,575,115,61,62,63,68,75,304,305,306,69,71,263,962,964,965,966,957,960,968,969,1140,975,978,973,974,589,591,595,596,601,1699,1705,1708,1357,1702,1703,1798,1354,1704,1352,1353,1355] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [2180,2183,2181,1849,2182,1822,1845,1846,1847,1850,1851,1814,1815,1816,1820,1817,2210,2211,1417,2184,2187,2204,2179,2203,2224,2229,2220,2221,2230,1410,1411,1418,1415,1357,1702,1703,1798,1823,1788,1692,1695,1704,2160,1355,1363,1366,1368,2163,2185,1393,1401] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [3607,4078,3660,3661,4043,3651,3665,3668,3605,3942,3945,3954,4428,4429,4430,4100,4101,4102,4103,4104,4105,4106,4075,3613,4390,3616,3618,4410,4434,4407,3643,4426,4450,4480] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [1143,600,601,612,679,1142,680,663,973,988,590,721,723,283,280,298] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [4202,4205,4208,4192,4220,4207,2393,2669,2322,2360,2663,2327,2328,2329,3961,4209,4214,4221] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [4367,2146,2147,2190,1367,4369,4361,4372,4373,1385,1386,1388,1506,2126,2125,2187,4359,3787,3785] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [2960,2962,2905,2906,2818,2807,2828,2829,2513,2514,2516,2531,3390,3392] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [3826,3827,3829,3795,3839,3871,3862,3435,3464,3465,3460,3461,3438,3458,3804] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
