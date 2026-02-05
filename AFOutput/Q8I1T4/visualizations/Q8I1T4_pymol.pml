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

load "data/Q8I1T4", protein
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

load "data/Q8I1T4_points.pdb.gz", points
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
select surf_pocket1, protein and id [858,731,955,730,665,666,671,919,918,945,947,704,697,980,981,1018,1019,795,827,1020,830,987,796,738,979,975,978,976,1436,1437,698,1731,1733,657,656,1756,1758,1391,1414,1417,1420,859,1386,1398] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [6144,6166,6157,6158,6257,6181,6182,6255,3976,3977,3545,3546,3595,3541,3543,3703,5635,5647,5652,7710,3548,7713,7717,7701,7702,5656,7709,5684,3569,3552,3557,3558,3566,3581,3596,3719,3720,3721,5623,5625,5626,5627,5629,5630,3593,3573,6258,6260,6262,6263,6264,6265,3873,3903,3904,5628] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [3730,5582,5599,5601,5603,3465,4437,4421,5566,4020,3509,3510,4436,3711,3488,3487,3464,3491,4435] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [1707,1732,1743,1869,1735,1765,1768,1875,1877,1740,1775,1398,1413,1824,1825,1828,1834,1837,1902,1777,1418,1733,1408,1414,1410,1407,1446,1839,1840,1844,1706] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [6572,6051,6052,6056,7463,7465,6600,6577,7445,7467,7470,7466,6319,6053,6083,6337,6338,6321,6567] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [663,665,666,667,670,917,942,944,946,940,909,661,706,1367,1371,1373,1366,1368,1375,664,668,1352,1355,1356] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [6451,6666,6710,6461,7743,7744,5727,6711,5756,6695,5753,6146,6154,6463,5694,5696,5698,6149,5729,5697,5718,5720,6153,6140,6157] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [1482,1484,1486,1481,1443,1706,1444,1446,1703,1707,1700,1704,1697,1699,1701,1702,1678,1679] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
