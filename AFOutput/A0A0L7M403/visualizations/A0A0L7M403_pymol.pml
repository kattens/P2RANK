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

load "data/A0A0L7M403", protein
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

load "data/A0A0L7M403_points.pdb.gz", points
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
select surf_pocket1, protein and id [941,987,936,984,986,951,944,946,948,950,972,1945,1958,1946,1952,2059,2058,1107,1108,1974,1513,1973,1518,1090,935,937,939,1560,1567,1557,2050,1535,1539] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [968,1915,1932,1933,1958,965,967,1914,1916,2059,951,946,948,950,987,1947,1107,1108,2126,2128,2129,2177,2086,2087,2172,2202,2203,2159,954,955,2167,2201,2235] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [1131,1133,1473,1149,1461,1147,752,1474,754,755,1460,1463,1476,1156,1157,554,558,559,957,953,567,561,2162,782,784,969,970,978,980,971,972] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [2067,1373,1371,1391,1297,1298,1512,1390,2081,2053,2080,2063,2064,1275,1276,1496,2082,1300,2052,2058,1323] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [1581,1582,1583,1584,1937,1940,1949,1950,2193,2194,2195,2227,2229,2468,2469,2512,2497,2499,2509,2192,2216,2525,2196] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [1841,1840,1842,1848,1849,1845,2877,2883,2891,1817,2343,2354,2356,2358,2360,2870,2872,2875,2876] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
