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

load "data/pf3d7_0203900_1_p1_5_3_exonuclease_putative__antimony-potassium_model.cif", protein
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

load "data/pf3d7_0203900_1_p1_5_3_exonuclease_putative__antimony-potassium_model.cif_points.pdb.gz", points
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
select surf_pocket1, protein and id [999,1000,1001,1002,1003,1004,1560,1801,3438,961,1795,1370,970,1367,1368,1374,1561,1602,1604,1380,972,973,976,998,1630,960,3432,3435,3436,3427,3431,977,1531,1406,1527,1529,1537,1789,1503,1405] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [4782,4784,3151,3153,3165,3166,3125,3127,4686,4689,4691,3123,4721,4726,4687,4688,3115,3149,3150,4728,4714,4716,4720,4604,4606] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [66,88,96,4041,4219,4012,4011,4032,4033,4007,4067] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [3692,3470,3446,3646,3762,3766,3776,3775,3445,3447] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [1729,1730,1853,4501,4502,1743,1745,4454,4457,4447,1848,1842,1844,1820,1822,1878,4443] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [1030,1031,1032,1051,1025,1584,1585,1070,1150,1151,1137] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
