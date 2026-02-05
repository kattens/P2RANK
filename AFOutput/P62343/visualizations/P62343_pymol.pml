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

load "data/P62343", protein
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

load "data/P62343_points.pdb.gz", points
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
select surf_pocket1, protein and id [923,954,1154,1171,1172,1720,540,1157,541,658,659,660,525,655,1229,485,486,487,499,501,502,491,492,1584,1585,1597,1572,1573,1586,1587,1588,505,75,77,76,58,1721,1723,1724,1725,1726,1727,1728,1743,1748,517,519,1612,1613,1218,1219,1193,1197,1026,1177,1200,1716,1719,953,642,489,490] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [581,582,583,618,421,423,595,597,603,604,606,3717,593,596,600,2995,2998,3756,3752,3753,3754,3755,3782,3777,638,1047,435,1048,1062,2986,2993,3003,3787,331,372,373,374,1061,2962,2963,625,3007,3011] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [1249,37,29,2186,16,18,1894,1898,1896,60,1248,1588,2114,1579,1272,1274,1281,2115,2141,2160,2159,1910] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [1501,1504,314,3565,3566,303,3518,3568,3534,3567,1499,967,305,306,307,965,1496,969,1498,981,966,968] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [913,914,915,1755,1762,1767,1832,1812,123,126,119,122,1851,131,151,1785,150,152,1811,167,165,166,145,147,148,149,142,1548] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [548,667,1147,1125,1127,533,450,563,453,1150,402,403,1145,1097,1123,404,427,405,406,426,428,438,447,666] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
