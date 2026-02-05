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

load "data/A0A5K1K8H0", protein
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

load "data/A0A5K1K8H0_points.pdb.gz", points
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
select surf_pocket1, protein and id [1424,1426,595,596,598,593,574,831,836,826,606,608,1419,1421,1422,1423,594,1425,571,573,1956,636,3911,3951,3919,3908,838,3907,1438,818] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.322,0.702]
select surf_pocket2, protein and id [1233,1116,1117,1231,1232,1625,1215,1481,1483,1631,1644,1647,1642,1482,2167,2170,2171,2172,2173,2175,1058,1059,1060,1064,1065,1673,2065,2066,1062,1063,1671,2038,1648,1663,1072,1077,1078] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.467,0.361,0.902]
select surf_pocket3, protein and id [2339,2341,2601,2343,2603,2604,2559,2558,2585,2353,2355,1690,1692,1693,1725,1717,2041] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.490,0.278,0.702]
select surf_pocket4, protein and id [1955,3646,3950,632,636,3922,3934,3647,3935,1947,1945,3636,3623,3661,1953,1944,1946,664,661] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.792,0.361,0.902]
select surf_pocket5, protein and id [2073,2075,2106,2098,1734,1746,2072,1707,1708,1709,1710,1798,1837,2078,1763,1765,1744,2110,2113,2114,1800,1824,1828,1802] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.659]
select surf_pocket6, protein and id [1520,1521,3465,996,1151,1167,998,1149,1208,1177,4129,4130,4131,4127,3461,3464,3466,1191,1178,1211] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.682]
select surf_pocket7, protein and id [3113,3111,3062,3621,3626,3611,1851,1852,1853,1854,3603,3148,3152,3153,3154,3155,3059,3110,3109] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.408]
select surf_pocket8, protein and id [2025,2026,2037,2038,2009,2171,2175,2179,2050,1086,1072,1078,2207,2208] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.361]
select surf_pocket9, protein and id [3674,3710,3672,3676,3697,3831,3833,3780,3784,3786,3699,3700,3701,3702,3764] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.408,0.278]
select surf_pocket10, protein and id [2459,2450,2452,2453,3020,665,668,3022,3038,3018,3021,3023,1939,1934,1935,1942,3028,1906] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.682,0.361]
select surf_pocket11, protein and id [1853,1854,3580,3581,3582,3579,1467,1886,1888,3606,1458,3626] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.659,0.278]
select surf_pocket12, protein and id [3320,4019,4037,4039,4040,3287,3321,3322,4003,4065,3418] 
set surface_color,  pcol12, surf_pocket12 
   

deselect

orient
