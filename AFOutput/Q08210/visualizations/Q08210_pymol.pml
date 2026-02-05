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

load "data/Q08210", protein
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

load "data/Q08210_points.pdb.gz", points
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
select surf_pocket1, protein and id [1899,3527,1898,1900,4274,4275,4276,4277,4278,4280,3526,3751,3757,1901,2262,3895,3893,2261,2277,1581,1582,4306,4307,2203,3745,3746,3749,3750,3752,3758,1579,1580,1550,1574,1575,1577,2185,2290,1556,1589,1590,1591,2184,2844,2274,2276,2278,2851,2291,1585,2080,1902,1904,1931,1932,2078,2301,1951,1614,1617,1583,1950,2303,2817,2835,2837,1939,2327,2328,2312,2295,2296,2158,2159,1558,2177,4281,4122,4126,4130,4272,4286,4119,3921,4269,4117,4118,4256,3742,1894] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [1581,1601,1603,1605,1607,1609,4306,4307,1571,1499,1509,1914,1915,4338,1633,1463,1465,1501,1600,1597,1599,1572,1550,1574,1575,1577,1474,4328,4297,4305,1433,1471,4302] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [1346,1347,1308,1332,1334,1335,1336,211,274,244,245,246,247,272] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [2501,2502,2505,2537,2538,2493,1853,2523,1707,2000,1997,2014,2015,2016,1710,1722,1732,1860,1739,1849,4391,1852] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [1366,1368,1369,1370,1372,1371,1374,1694,1695,1698,1700,235,212,1716,1345,1334,1336,211,1717,236] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [1323,1408,1409,1295,1297,1420,1427,1428,1407,1291,1293,1418,1316] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
