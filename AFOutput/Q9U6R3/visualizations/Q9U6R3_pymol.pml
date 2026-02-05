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

load "data/Q9U6R3", protein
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

load "data/Q9U6R3_points.pdb.gz", points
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
select surf_pocket1, protein and id [1186,1160,1183,1185,1187,803,620,755,768,154,155,318,319,320,1271,508,1262,749,750,826,780,772,142,143,192,194,195,136,137,140,302,139,149,158,145,147,1168,1264,1267] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [1420,1421,1422,1425,1416,1293,1294,1487,1546,1120,1587,1589,1119,1123,1290,1126,1384,1385,1410,1620,1673,1676,1592,1462,1460] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [403,405,367,161,163,1486,1488,162,366,172,173,175,170,373,377,1269,1270,1271,1293,1294,1447,1487,1455,1446,1449,1445,1134,1292,1475,1477,1476,1456] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [1517,161,163,1515,1159,1488,1269,1270,1271,173,175,1547,1134,1293,1487,1148,1292,1167,1168,1516,1514] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [1047,1051,1690,1328,2438,2439,2441,2443,2444,2449,2452,2457,1692,1718,2434,1691,1694,1682,1683,2423] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [2053,2051,2065,2067,2406,2408,2409,1608,1658,1660,1647,1659,2398,1682,1683,1684,1696,1666,1667,1677,2097] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [1539,1581,1793,813,817,849,1540,850,1569] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [1810,1806,2272,2266,2270,2271,2310,2518,2520,908,910,911,912,2284,2288,1804,1807] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
