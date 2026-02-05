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

load "data/Q9BH77", protein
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

load "data/Q9BH77_points.pdb.gz", points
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
select surf_pocket1, protein and id [1810,1812,1813,1801,1802,1808,1811,1803,1806,2304,2592,2330,2282,2284,2200,2202,2329,2208,2996,2204,2206,1095,1096,1414,1400,1418,1415,1814,1820,1821,1816,1988,1818,1819,1991,1993,2303,1847,1850,2593,2618,2986,1098,1100,1425,1102,1992,1423,1434,1435,1436,1570,1488,1512,1513,2584,2585,2588,898,2589,2594,2597,2559,2575,2577,2595,2609,1093,1097,1099,1103,1116,1123,1124,1090,1568,1833,1834,1964,1849,1537,888,1798,905,940,941,944,1799,887,890,897,894,2188,937,935,2547,925,928,885,886,1402,891,893,1081,1807,2185,2186,2194,2543] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.702,0.278,0.533]
select surf_pocket2, protein and id [3045,3047,3018,3021,3048,3050,3423,2208,2261,3020,2206,2553,3011,3013,2268,2260,2987,2266,3400,3402,2215,2242,2244,2252,2212,3370,3371,3372,3373,3375,3393,2538,2543,3349,3353,2218,3394,2545,2554] 
set surface_color,  pcol2, surf_pocket2 
   

deselect

orient
