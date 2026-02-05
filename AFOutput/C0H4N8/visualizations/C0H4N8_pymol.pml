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

load "data/C0H4N8", protein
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

load "data/C0H4N8_points.pdb.gz", points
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
select surf_pocket1, protein and id [270,1228,1229,1230,1226,1227,1257,1291,1222,1124,1102,1113,702,709,1085,250,252,253,675,678,74,89,683,1139,698,1140,699,700,524,658,1220,1255,93,94,143,146,87,91,92,268,269,1282,105,108,104,116,119,123,145] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.490,0.278,0.702]
select surf_pocket2, protein and id [270,1228,1229,1226,1227,1257,1291,1290,1368,1350,1354,1355,1343,1345,1349,1384,1386,1420,1081,1083,1084,1085,1069,1071,1097,1100,1102,1070,1493,1496,1451,1259,1292,1322,1267,1268,1320,1318,125,113,115,114,1344,1090,1405,1404,1414,1415,1406,1450,1500,1502,1447] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.682]
select surf_pocket3, protein and id [2469,2434,668,1170,1162,2442,2420,487,497,1208,2245,2246,2443,2470,1186,2273,2274,2272,2305,529,666] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.408,0.278]
select surf_pocket4, protein and id [1397,1399,727,767,1115,725,729,1097,1100,1673,1674,1624,1658,1108,1625,1409,1411] 
set surface_color,  pcol4, surf_pocket4 
   

deselect

orient
