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

load "data/Q8WQR3", protein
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

load "data/Q8WQR3_points.pdb.gz", points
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
select surf_pocket1, protein and id [1458,1455,1456,1457,3296,4087,4302,4091,4301,2812,3035,3307,1474,1476,3978,4102,1717,1722,1723,1725,3384,3382,3346,3347,4496,4298,4319,4313,4499,2813,1454,1444,1446,1728] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [3072,3381,4836,3379,4775,4778,4505,4770,1437,1475,1439,1440,1441,4869,1719,1720,4521,712,4527,4528,4503,4504,4853,4854,4860,1429,1431,1478,1455,1456,1457,4496,4494] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [1404,664,1406,1408,1377,1374,1376,1378,1379,1380,1664,1667,1626,1340,661,662,663,665,631,659,628,634,777,164,169,172,215,213,1627,203,674,672,630,633,175] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [3978,4099,4102,4103,1717,3975,3977,1722,1723,1725,1732,1734,3904,3347,3320,3323,3335,3338,4095,1728,3894,3887,3888] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [4800,4758,2469,2470,3454,3455,3453,2481,3114,2488,3081,3089,3091,4742,2458,2463,2465,2444,4788,2476] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [4736,4735,4756,4733,3090,3092,4730,4732,4734,4484,2824,4512,4771,4513,4477,2858,4705,3074,3077,2823,2819,2825] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [4841,4843,3370,1987,1988,1984,3360,4812,1750,3339,3359,3362,2024,3361,3363,1732,1734] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [1664,1667,1626,1662,1684,1624,1651,1653,1650,1656,1406,1407,1408,164,163,4865,173,175,4857] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [1488,1388,1391,1518,1423,1424,783,784,742] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
