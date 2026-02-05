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

load "data/Q02595", protein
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

load "data/Q02595_points.pdb.gz", points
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
select surf_pocket1, protein and id [524,590,591,667,668,647,608,508,509,1396,1409,1413,1404,1411,1430,1306,1307,1308,1311,1406,1407,923,925,1064,1091,1093,912,1080,646,607,489] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [974,1566,1568,1938,969,970,971,972,975,976,1025,973,1129,1382,1127,1130,2036,1014,1143,1144,1145,1146,2045,2046,1513,2035,2039,1911,2038,2043,1531,1533,1939,1536,1540] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [1014,1143,1145,1146,1268,2045,2046,2047,989,988,992,1005,1007,2060,2061,2062,1881,2069,2068] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [3643,3653,3654,3656,3657,3658,3620,1955,1954,1956,1752,1960,1987,1749,2000,3622,3644,3682,1963,3689,3691,1352,1354,1363,1366] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [2060,1226,1234,2062,1223,1161,1005,1007,998,1001,1014,1145,1146,1268,2046,2047,1162,989,992,1009,1235,1237] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [3233,2774,2778,2772,2773,2775,2777,2770,2908,2911,2912,2735,2738,2737,2740,3231] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [749,747,778,780,818,756,513,863,875,906,516,1435,720,876,1443,1445,1446,1447] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
