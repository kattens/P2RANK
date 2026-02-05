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

load "data/Q27739", protein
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

load "data/Q27739_points.pdb.gz", points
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
select surf_pocket1, protein and id [2999,2975,2994,2998,2976,2380,2995,2423,2425,2403,2407,2408,2387,2947,2949,2951,2381,2322,2324,2355,2357,3028,3029,2996,3030,3057,2445,2446,2448,2450,3003,3005,2447,2449,5509,5511,5485,5487,5489,2409,1013,1015,2405,2406,1034,1069,1070,2424,2458,1035,1037,2979,2982,2948] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [358,412,414,415,375,376,377,389,398,401,362,929,931,935,510,526,910,527,359,364,367,371,3041,940,5595,5597,5598,5599,5592,5593,528,634,393,5617,2798,5591,742,909,932,2771,2783,954,956,958,2799,945,946,951] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [3004,1009,1011,1012,1013,1015,981,982,1007,1010,2482,976,979,2448,2450,3003,3005,2449,5509,5511,5486,5487,5489,2501,2499,1021,1023,2478,2479,2480,2481,2487,5517,5518,5519,2534,2535,3029,2825,2826,5547,5548,947,950,949,983,2982,939,940] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [769,491,478,505,768,764,767,901,766,308,311,195,197,765,776,292,293,202] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [5516,5521,5522,5524,2560,6853,6852,6966,5514,5544,2559,6962,6823,6825,6814,5515,2508,2509,2532,2534,2522,6840] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [2647,6667,6664,2677,6669,2672,2676,7455,5914,5903,5905,5908,5915,5909,6656,6658,6660,7451,7453,7456,5918,5942,5916] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [1038,3131,3133,3130,1001,1003,999,3129,3127,3125,3093,3090,3100] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
