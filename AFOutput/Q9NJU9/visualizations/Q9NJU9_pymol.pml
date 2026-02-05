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

load "data/Q9NJU9", protein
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

load "data/Q9NJU9_points.pdb.gz", points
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
select surf_pocket1, protein and id [884,885,886,1456,1458,4067,1453,4032,4052,4053,4054,4057,4060,4083,4091,4109,937,939,941,159,953,1140,1144,4033,1102,1158,1457,3382,3383,3384,4031] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [1966,2282,2300,1624,2545,2284,2285,2286,2287,2288,2290,1625,1649,1657,2500,2501,2546,2543,2527,2302] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [1382,3858,3860,1844,1883,3859,1880,1878,3564,3566,3885,820,824,1381,817,3813,3817,3887,816,3821,3829,1363,831,1366] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [1559,1993,2099,2100,2102,2103,1975,1581,1007,1165,1577,1424,1994,1182,2111,1605,1061,1010,1181,1008,1004,1060,1058,1005,1011,1013,1015,1017,1022,1023,1180] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [2391,2394,2207,2208,2209,2210,2211,2213,2381,2921,2402,2403,2185,2182,2184] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [3092,2051,2053,1751,2070,3100,3474,3441,2052,3136,3118,3119,3116,3091,3093,3095,3098] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
