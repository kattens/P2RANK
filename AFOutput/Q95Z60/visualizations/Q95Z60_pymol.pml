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

load "data/Q95Z60", protein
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

load "data/Q95Z60_points.pdb.gz", points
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
select surf_pocket1, protein and id [4350,5247,5251,1466,1739,1452,5026,5027,5322,5323,5324,1709,1711,5028,1485,1486,5266,5267,5013,4638,4646,4651,4667,3427,3430,3455,3433,3458,1760,1772,1763,1769,4351,4352,4353,4354,4355,4364,5326,5347,5325,5320,5321,5308,4641,5299,5280,2460,2480,2464,5329,5327,5334,5337,5339,5340,5341,5342,2485,2490,2492,2499,1783,1781,1784,2506,2509,3456,4349,4333,4348,4381,4379,4380,4295,4636,1719,1718,1720,1710,4621,4642,4647,4648,1740,1752,3751,4366,4398,3464,3490] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.490,0.278,0.702]
select surf_pocket2, protein and id [1641,1652,1624,5449,710,697,712,715,5430,5446,5448,5014,5017,690,691,692,4672,4684,4671,4678,1621,93,117,699,700,703,693,696,115,116,1653,1656,1657,744,1493,1658,1660] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.682]
select surf_pocket3, protein and id [2675,557,561,558,2579,2455,2676,2685,2690,2714,2715,2716,2491,579,2516,578,2544,2551,2553,2556,2487,2471] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.408,0.278]
select surf_pocket4, protein and id [1384,1396,1386,1385,1351,1356,3062,1347,1339,2337,2339,2342,2329,3636,3637,3638,2847] 
set surface_color,  pcol4, surf_pocket4 
   

deselect

orient
