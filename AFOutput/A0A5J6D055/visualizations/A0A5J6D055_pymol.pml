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

load "data/A0A5J6D055", protein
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

load "data/A0A5J6D055_points.pdb.gz", points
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
select surf_pocket1, protein and id [831,858,827,829,830,819,824,825,803,806,809,820,823,989,860,866,868,867,875,897,898,928,859,874,387,311,312,1326,1311,295,296,297,298,822,65,64,416,417,418,419,1301,1302,1304,414,415,1343,927,992,1312,1314,1320,1310,1333,990,1323,1325,383,384,386,412,423,425,426,929,953,934,901,903,899,900,74,77,78,273,270,313,269,272,1319,301,303,275,1563,1562,69,70,379,378] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.702,0.278,0.533]
select surf_pocket2, protein and id [1665,1666,1670,1672,1609,1648,1658,1660,1608,1470,1472,1473,1474,1487,1488,1467,1468,1469,1471,1447,1448,1449,1451,1647,1650,214,215,216,217,218,219,220] 
set surface_color,  pcol2, surf_pocket2 
   

deselect

orient
