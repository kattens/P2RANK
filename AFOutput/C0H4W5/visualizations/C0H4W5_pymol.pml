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

load "data/C0H4W5", protein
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

load "data/C0H4W5_points.pdb.gz", points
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
select surf_pocket1, protein and id [2822,2834,2835,2847,5655,2823,5657,5659,502,901,902,734,5653,5656,385,5661,5663,5662,519,520,351,356,357,363,361,406,407,367,368,946,950,937,938,943,2863,924,925,926,927,907,2862,921,923,350,352,354] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [2520,5609,5611,2510,2512,2886,2889,2890,3047,3043,2895,5573,5574,5595,5597,5598,3055,3053,2444,2489,2445,3046,3037,3035,3040] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [2529,2530,2531,932,942,2493,2495,2413,428,2370,2371,2385,2387,2388,2409,2411,2412,2349,2337,990,1005,1007,920,923,338,353,2372,2373,2375,950,969,351,2382,2480,2481,2502] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [483,761,467,469,470,760,269,447,187,189,194,284,229,267,193,756,758,759,893,197,755,757,765,285] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [6722,6724,2736,2740,5973,5978,5967,7517,7519,5977,2735,2737,7133,7134,7506,2758,2760,2762,6720,6728,2711,6725,6726,6741,7518,7520,7516,6704,5979,5980,5982,6006,5969,6715,5972,5970] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [2513,2544,2546,5612,5611,2512,2514,2542,2547,5549,5573,5575,5574,2551,2598,3077] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [428,2906,2907,489,932,2493,934,935,918,920,923,487,490,2488,2434,2445,2433,2490,2481,2410,2889] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [7190,7344,7345,7347,7125,7416] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
