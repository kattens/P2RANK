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

load "data/Q6PLK2", protein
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

load "data/Q6PLK2_points.pdb.gz", points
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
select surf_pocket1, protein and id [1041,1047,2158,2162,1055,2160,2017,2033,2034,669,674,678,670,1678,2175,2176,2177,1337,2184,2183,2185,1341,1342,680,692,1212,1213,1229,1375,1350,2161,1064,1067,679,1050,1053,1063,1065,1315,1316,2153,2046,2058,2045] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [1032,1084,1086,1087,1037,1041,1047,2158,2162,1029,1034,1678,1211,1212,1213,1650,1633,1195,2072,2073,2153,2154,2046,2058,3347,3349,1654,1676,1677,1481,1624,1627] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [2198,700,729,2009,2282,725,2200,697,1328,1333,1366,1340,2190,2177,1343,2179,2180,2182,698,756,1330,716,718,722,726,721,711,2193,2201] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [1717,1713,3233,3234,1686,2080,3231,1779,1811,1749] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [2431,2434,2432,2433,2937,2977,2223,2224,2226,2229,2230,2234,2424,2426,2429,2435,2928,2930,2438,2929,2976,2974,2933,2413,2411,2422,2423,2260,2363] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [2587,2588,2333,2589,2544,2545,1697,1698,2582,2049,2613,2614,2322,2615,2306,2321,2323] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [1520,1522,3662,1505,1152,1191,1169,1507,3690,3664,3682,3685] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [3203,3204,3114,3103,3108,3115,1834,1830,3209,3224,3227,3221,3222,1800,1801,1805] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
