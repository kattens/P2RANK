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

load "data/Q965D5", protein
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

load "data/Q965D5_points.pdb.gz", points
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
select surf_pocket1, protein and id [1796,1798,1803,1805,1807,1094,1088,1090,1091,1092,1095,1408,1410,1395,1118,1119,2580,2572,2586,2588,2589,2584,2587,2576,2579,2981,2590,2592,2991,1791,1795,881,882,883,885,1793,886,1397,1802,880,1076,2570,930,920,923,935,888,892,893,896,900,919,901,902,903,2554,932,2542,2550,1806,1797,1799,1801,1984,1412,1411,1415,1413,2195,2197,2279,2200,2201,2277,2324,2325,2299,2199,2189,2537,2180,2181,2183,2544,2546,2203,2611,1098,1093,1097,1111,1409,1508,1563,1565,1532,1503,1809,1810,1811,1816,1959,1983,1986,1813,1814,1815,1985,1988,1418,1420,1431,1987,1429,1483,1842,1844,1845,2613,2297,2298,1828,1829] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.616,0.278,0.702]
select surf_pocket2, protein and id [2210,2203,2207,2255,2256,3368,3365,3366,2540,3344,3348,3369,3006,3015,2548,3016,2549,2201,2538,2247,2263,2261,3042,3045,3417,3418,3388,3043,3008,3011,3040,2240,2242,3389,3395,3397,3387,2237] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.361]
select surf_pocket3, protein and id [2305,2272,2281,1875,1865,1872,2254] 
set surface_color,  pcol3, surf_pocket3 
   

deselect

orient
