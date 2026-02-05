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

load "data/Q9GNB4", protein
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

load "data/Q9GNB4_points.pdb.gz", points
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
select surf_pocket1, protein and id [800,802,861,862,1239,763,764,794,761,765,236,237,238,239,240,809,796,801,793,831,5,1236,1244,1245,1246,1277,1248,1253,1496,1497,1235,887,15,18,19,214,252,253,254,274,209,211,216,244,210,3,6,10,320,319,326,327,328,835,837,247,241,242,353,355,357,359,360,358,356,366,833,834,836,838,756,739,742,745,753,923,758,759,1267,1254,1257,1259,1260,749] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.490,0.278,0.702]
select surf_pocket2, protein and id [1306,1347,1351,1348,1143,1183,1185,519,522,517,1120,1140,1121,1211,1190,1359,1231,1212,1113,1210,1207,1229] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.682]
select surf_pocket3, protein and id [1359,1373,1360,1369,1211,1363,1204,1393,1395,1348,1,1229,1219,1224,1221,1231] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.408,0.278]
select surf_pocket4, protein and id [893,894,700,643,1046,669,672,895,1170,1159,1165,1166,617,619,640,642,618,1048] 
set surface_color,  pcol4, surf_pocket4 
   

deselect

orient
