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

load "data/Q8IJP5", protein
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

load "data/Q8IJP5_points.pdb.gz", points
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
select surf_pocket1, protein and id [1913,1915,1917,1916,2127,2129,2130,2131,1611,1898,2113,2115,1609,995,994,996,1894,1896,1928,1927,1972,2013,1581,2088,2066,2132,2133,2135,2014,2056,2061,1576,1577,1579,1575,1013,1011,1303,1305,1296,1299,1300,1014] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [1036,1041,1044,1015,1020,1021,1014,1012,1013,1964,1965,1966,2698,2701,1921,2433,2429,2689,2428,2424,2382,1038,1040,1032] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [1036,1041,1044,1015,1021,1014,1013,1011,1964,1965,1966,1962,2701,1918,1920,1922,1923,1928,1921,1927,1913,1915,1917,995,994,2433,1038,1040] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [2179,828,858,803,2155,2198,801,824,798,800,2176,2194,2183,2031,558,559,560] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [1939,2690,1954,1957,2652,552,2203,2209,2205,2207,591,2657,594,2669,2651] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [144,147,148,2324,2326,2302,2304,2313,2319,2336,1115,1487,1489,91,114,115,1478] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [587,2655,2660,2661,586,588,589,591,2657,2669,2647,2667,2668,2651,2656,2658,2653,2635,2648] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
