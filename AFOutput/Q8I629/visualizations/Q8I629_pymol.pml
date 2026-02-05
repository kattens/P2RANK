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

load "data/Q8I629", protein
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

load "data/Q8I629_points.pdb.gz", points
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
select surf_pocket1, protein and id [733,843,845,1726,1728,1285,662,855,857,858,1265,844,1311,1321,734,671,688,689,659,1271,1287,1292,1725,1131,1291,1262,1283,1132,1729,1730,1802,1711,1805,1807,1803,1701,1050,1808,1013,1049,1809,690,859,860] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [55,56,58,59,369,366,370,306,300,302,303,304,305,307,53,57,92,20,19,27,29,66,361,28,329,363,265,267,260,266,60,238] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [212,93,244,462,132,133,222,407,246,397,406,429,432,56,58,369,92,66] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [1685,1939,1916,1932,2189,2190,2192,2194,1929,2201,2114,2115,2116,1702,1337,1338,1688,1691,1696,2154,2152,2153] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [1225,558,1206,1207,1224,725,530,743,524,497,556,517,559,520,528,569,496,866,880,881,883,885,886,887,706,708,1239,571] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [31,64,66,361,28,36,37,38,39,41,398,394,400] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [1809,690,696,1823,876,972,984,986,989,1808,1821,1822,1014,717,1825,1831,975,1824,951,1673] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [1351,1352,1353,1308,1737,1738,1757,1759,1763,1760,1515,1517,1479,1481,1508,1778,1780,1388,1448] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
