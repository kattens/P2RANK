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

load "data/Q962N7", protein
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

load "data/Q962N7_points.pdb.gz", points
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
select surf_pocket1, protein and id [1721,3351,3350,3311,3308,3073,1460,1461,1462,2816,2817,4503,4500,4317,4323,4464,3076,1732,1478,1480,1458,4095,3981,3327,3892,3300,3982,4306,4302,4305,3039,2800,4309,3324,4106,4107,4091,3908,3898,3339,3342,3891,1726,1727,1729,1736,1738] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [1724,3375,4839,3373,1482,3072,3076,3383,3385,4782,1445,4873,4779,4840,4849,4853,4857,1459,4509,4507,4532,714,4525,4508,4531,1460,1461,4500,4323,4774,4808,1433,1435,1438,1441,1443,1444,716,1723,1479] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [4775,3096,4736,4516,4517,4738,4739,4760,4740,2827,2828,2823,2824,2831,3094,2843,3078,3081,4709,4734,4737,2829,4481,2862,4488,2850] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [3457,3458,2492,2485,3118,3459,2474,2480,3093,3095,2448,2462,2473,2467,2469,4792,4804,3085,4762] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [3363,3365,3366,3367,1991,4816,4847,3364,4819,1736,1738,1754,3343,3368,2028,1992,1988,1753] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [1381,1631,1671,638,1378,1380,1382,1383,1384,666,667,668,1408,1410,635,665,779,781] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [858,946,825,546,550,1018,849,850,851,852,887,854,1040,1044,978,1015,1016,1017,975,944,945] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [1492,1392,1395,1522,1427,1428,746,788,787] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
