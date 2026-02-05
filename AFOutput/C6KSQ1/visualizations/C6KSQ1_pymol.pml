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

load "data/C6KSQ1", protein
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

load "data/C6KSQ1_points.pdb.gz", points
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
select surf_pocket1, protein and id [1297,448,858,862,447,288,291,339,340,1377,908,915,1298,1271,905,289,294,1283,463,464,465,1382,1386,306,1379,1380,888,879,884,292,904] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.310,0.702]
select surf_pocket2, protein and id [2798,2799,597,2743,2744,2782,788,2780,623,588,517,586,825,493,494,590,592,594,591,767,768,785,786,789] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.498,0.361,0.902]
select surf_pocket3, protein and id [1584,1873,1582,1923,1549,1574,1539,1547,1967,1957,1924,931,933,934,1275,1257,1274] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.525,0.278,0.702]
select surf_pocket4, protein and id [1312,868,870,1364,1365,872,876,71,1321,1322,1345,1347,696,693,695,1332,82,87,92,427,747,426,81,67,79,69] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.851,0.361,0.902]
select surf_pocket5, protein and id [407,377,378,398,401,116,157,160,115,117,118,205,206,184,186,181,183,738,739,740,753,751,754] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.600]
select surf_pocket6, protein and id [2813,2792,2794,2796,2789,759,622,735,761,763,765,767,654,653,663,2795,2797,2798,2799,625,664,754] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.596]
select surf_pocket7, protein and id [349,350,351,471,469,818,834,836,815,816,817,219,264] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.325]
select surf_pocket8, protein and id [1483,1484,1230,1233,1234,1758,1759,1480,1462,1720,1630,1784,1628,1653,1723,1728,1729] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.478,0.361]
select surf_pocket9, protein and id [1283,312,322,323,1385,313,1238,1242,1282,1383,1402,1407,1409,1510,1512,1258,1259] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.510,0.278]
select surf_pocket10, protein and id [2610,2587,2588,2464,2612,2455,2460,2505,2500,2511,2513,1086,1088,2536] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.831,0.361]
select surf_pocket11, protein and id [2561,2578,2580,2565,2568,2559,2569,2574,2563,1060,1061,1062,707,1348,1349,1350] 
set surface_color,  pcol11, surf_pocket11 
   

deselect

orient
