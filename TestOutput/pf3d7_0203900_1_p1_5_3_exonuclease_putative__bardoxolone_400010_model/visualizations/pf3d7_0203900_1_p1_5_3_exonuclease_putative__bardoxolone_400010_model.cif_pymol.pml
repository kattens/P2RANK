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

load "data/pf3d7_0203900_1_p1_5_3_exonuclease_putative__bardoxolone_400010_model.cif", protein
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

load "data/pf3d7_0203900_1_p1_5_3_exonuclease_putative__bardoxolone_400010_model.cif_points.pdb.gz", points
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
select surf_pocket1, protein and id [1528,1529,1531,1406,1527,1560,1785,1801,1802,1503,1803,1405,1786,1787,1789,1369,1374,1559,1561,3438,970,1367,1368,1370,1630,1001,1003,1004,999,1000,1002,1602,1604,976,961,972,1795,977,973,998] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [3150,3151,3153,3125,3127,4716,4718,4688,4686,4783,4784,4782,3166,4691,3123,3164,4604,3155,4721,4724,4728,4720] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [1822,1745,1820,1878,1853,4457,4502,4454,4501,1729,1730,1844,1845] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [3470,3622,3834,3445,3446,3447,3646,3776,3692,3766,3775,3621] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [1031,1583,1584,1585,1070,1136,1137,1025,1051,1150,1151,1030,1032] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [3198,3200,4545,4574,4576,3202,4571,4546,3190,4775,4777,4535,4537,3187] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
