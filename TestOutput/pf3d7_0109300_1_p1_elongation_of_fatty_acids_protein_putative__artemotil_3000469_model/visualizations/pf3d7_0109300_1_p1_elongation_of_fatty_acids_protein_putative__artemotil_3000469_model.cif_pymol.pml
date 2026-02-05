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

load "data/pf3d7_0109300_1_p1_elongation_of_fatty_acids_protein_putative__artemotil_3000469_model.cif", protein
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

load "data/pf3d7_0109300_1_p1_elongation_of_fatty_acids_protein_putative__artemotil_3000469_model.cif_points.pdb.gz", points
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
select surf_pocket1, protein and id [1826,1545,1547,1384,1558,1559,1511,1381,1382,1513,1404,1378,1380,1544,1500,1499,1505,1506,1549,1793,1802,1804,1825,2064,2042,2073,2606,1578,1803,1577,1580,1360,1553,876,1383,1407,1584,1858,2009,2008,2016,2041,1985,1867,1868,1869,1870,1871,1872,841,1441,1443,1416,1418,2631,2633,1502,1504,2630,2632,1484,1485,1417,2604,1866,1865,1897,877,1898,840,1899,1902,2674,1945,1946,1947,1460,1860,1986,1944,1895,1896,1928,1987,2688] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [1602,1604,1641,1643,1295,1747,1749,1711,1305,1611,1613,1768,1769,1770,2065,1732,1734,1735,2540,2535,2537,2538,2539,2526,2529,1578,1771,1297,1579,1574,2565] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [1167,1200,1204,1168,1206,1651,1653,1654,1682,1678,1679,1686,1683,1647,1239,501,1685,1749,1645,1710,1712,1713,1716,1709,1689,1305,1648,1640,1643,1644,1268,1202,1269] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [1315,1318,1312,1346,1347,1348,1349,1350,930,931,1279,928,926,925,894,868,1345,927,929,903] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [1318,1310,1312,1348,1350,930,931,1279,1280,1281,928,1283,1285,1282,1284,1286,416,1259,406,926,954,927,929] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [908,909,947,881,883,884,885,886,887,888,910,911,917,1846,1848,1849,1882,1883,1884,1909] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [446,447,444,1246,398,405,407,1274,1275,487,490,479,1313,1284,1286] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [1332,1363,1364,1365,1369,1370,1374,1367,673,1399,639,640,643,646,671,672,674,1392,1396,611,637,614] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [1336,1338,1339,1627,615,1334,1335,585,1311,1312,1313,492,519,521,1626,586] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [1664,1666,561,562,564,577,578,560,15] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
