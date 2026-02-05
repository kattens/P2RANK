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

load "data/Q71KM3", protein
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

load "data/Q71KM3_points.pdb.gz", points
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
select surf_pocket1, protein and id [2905,2921,789,469,493,2525,167,470,788,803,804,2526,2904,2972,727,728,407,408,454,455,456,2777,431,452,2966,2968,2969,2970,2973,385,451,453,383,433,2464,183,186,823,2498,824,2802,2816,2817,2818,2775,2725,2776,2724,2723,2887,2715,2716] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [1832,1833,2309,2324,1816,1818,2343,1819,2342,1276,1278,1279,1180,1182,1794,1815,1817,1366,1262,1380,1264,1364,1365,1854,1856,2202,2204,1778,2201,1548,1549,2310,1381,1580,909,972,1564,1583,1345,1349,1170,1173] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [1689,1686,1688,1697,1698,1699,41,43,45,1719,1724,1729,1733,1737,2014,76,77,2035,2037,1717,65,68,44,11,13,2033,2036,2028,2050,2051,2055,2060,2065,1740,2116,2139,1741,2149,2151,1735,2005,2114,2115,2108,2137] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [1784,1785,1786,1787,1788,2133,1825,2350,2352,2353,2123,2124,2125,2333,2334,1613,2092,2372,2094,1782] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [2677,2679,2683,2684,2690,2671,2831,2847,2848,2852,2853,1628,1666,1668,1705,1707,2689,1662,1655,1653] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [574,756,758,519,524,525,527,529,530,514,704,706,745,743,614] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
