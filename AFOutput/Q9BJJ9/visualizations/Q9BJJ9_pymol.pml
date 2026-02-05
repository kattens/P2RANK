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

load "data/Q9BJJ9", protein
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

load "data/Q9BJJ9_points.pdb.gz", points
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
select surf_pocket1, protein and id [1807,2586,2587,2589,2590,2572,2592,1798,1088,1090,1092,1093,1408,1409,1091,1095,1395,2570,2576,2584,903,2579,2580,2583,1094,1118,1119,923,1791,1793,1794,930,932,1796,880,881,882,883,1076,920,900,885,886,888,892,893,2588,2611,2613,1844,1097,1811,1813,1814,1815,1098,2554,2544,2546,2550,2996,2542,2986,1806,2324,2325,2180,2181,2183,1803,1795,1799,1801,1802,1415,1410,1411,1412,1413,2187,2195,2197,2199,2201,2203,2189,1845,2297,2298,2299,2279,1820,1842,1805,1816,1983,1808,1809,1810,1420,1987,2277] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.702,0.278,0.533]
select surf_pocket2, protein and id [3373,3045,3047,3050,3371,3372,3044,3084,3393,3370,3375,3349,3353,3374,3423,3086,2201,2203,2207,2533,2538,2540,2263,3046,3048,3013,3016,2262,2255,2256,2261,2987,2988,3422,3014,3042,3011,3020,3018,2548,2549,3021,2546,3392,3394,3400,3402,2237,2210,2213,2239,3378,2247] 
set surface_color,  pcol2, surf_pocket2 
   

deselect

orient
