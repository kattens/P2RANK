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

load "data/O96197", protein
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

load "data/O96197_points.pdb.gz", points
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
select surf_pocket1, protein and id [1622,1688,2167,2169,2127,2129,1507,1508,2065,2067,2069,2102,2104,2155,2157,2162,2163,2165,2168,2137,2176,1861,1862,1957,1899,1900,1886,1888,1890,2156,1884,1887,1889,2132,2159,2130,1857,1898,1883,1893,2092,2095,2096,2091,2093,2097,2100,2062,2098,2135,2131,2133,1922,1923,1885,1606,1689,1604,1505,1596,2200,2199,1835,1836,1837,1838,1839,1840,2442,1847,1850,2471,2185,2187,2188,2189,2191,1892,2481,2483,2467,2469,2502,2441,2466] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.341,0.702]
select surf_pocket2, protein and id [8196,8211,8458,8459,8460,8157,8152,8895,9237,9228,9338,9340,8171,8172,8162,9217,8210,8442,8700,8806,9330,9333,8155,8826,9252,9253,9332,8859,8867,8824,8829,8833,8151,8153] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.424,0.361,0.902]
select surf_pocket3, protein and id [8545,7904,7906,7907,7909,7912,9469,7940,7903,7905,7934,7943,7941,7945,9465,9487,9468,9363,7974,7975,7976,8585,9380,9381,7963,9358,9360,9376,9368,9371,9377,9357,8584,9355,9384,9386,7914,7918,7913] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.435,0.278,0.702]
select surf_pocket4, protein and id [2600,2601,2602,2624,2594,2626,2638,2458,2461,2436,2462,2425,2429,2434,2404,2628,2629,2630,2632,2762,2763,2627,2470,2507,2508,2603,2216,2218,2640,2258,2472,2219] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.698,0.361,0.902]
select surf_pocket5, protein and id [1606,1689,1829,2228,1828,1813,1604,1595,1596,1598,1589,1707,1712,1591,2198,2200,2194,2197,2199,2239,2223,2226,2222,2224,2232,2233,2237,2265,2185,2187,2188,1839,1840,1688,2167,2169,2163,2165,2168] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.651,0.278,0.702]
select surf_pocket6, protein and id [2404,2761,2628,2629,2630,2632,2762,2760,2763,2398,2402,2627,2392,2426,2428,2390,2395,2396,2393,2734,2732,2461,2436,2462,2425,2429,2434,2594,2626,3001,2759,2758,2999,2963] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.824]
select surf_pocket7, protein and id [2548,2572,2940,2573,2574,2823,2796,2798,2797,2561,2593,2595,2822,2824,2933,2964,2938,2939,2963,2924,2490,2566,2864,2865,2896,2893,2895,2897,2899,2522,2460,2461,2462,2594,2762,2763] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.533]
select surf_pocket8, protein and id [9338,9339,9340,9337,9196,8196,8211,8459,8186,8188,9361,9362,9200,9217,8172,8175,8179,8182] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.545]
select surf_pocket9, protein and id [3941,4594,4595,4596,4477,4478,4476,4577,4578,4212,3905,4250,3875,3873,3939,3874,3906] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.318]
select surf_pocket10, protein and id [7333,7334,7481,7483,7309,7311,6896,6897,6899,6901,6915,7453,6894,7339,7340,7342,6898,6900,6867,7307,7443,7446,7419,7418,7335] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.451,0.361]
select surf_pocket11, protein and id [9534,8887,9798,9797,9498,9216,9227,9229,8882,8883,8884,8885,8886,9518,9519,9520] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.459,0.278]
select surf_pocket12, protein and id [9259,9287,9260,9286,9288,9289,9042,8852,8849,8851,8853,8855,8902,8958,8973,8975,8959,8901,8903,8875] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.729,0.361]
select surf_pocket13, protein and id [7283,7278,7279,7849,7823,7356,7350,7354,7318] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.675,0.278]
select surf_pocket14, protein and id [1727,1529,1725,1728,1755] 
set surface_color,  pcol14, surf_pocket14 
   

deselect

orient
