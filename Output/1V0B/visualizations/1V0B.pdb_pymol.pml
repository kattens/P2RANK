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

load "data/1V0B.pdb", protein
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

load "data/1V0B.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [642,1150,1157,640,239,254,255,256,91,140,139,100,101,84,86,88,82,1042,1044,1055,1158,1045,1046,1047,697,93,1071,1070,676,677,682,669,650,666,664,724] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [2432,2433,2434,3262,3263,3244,3342,3236,3234,2889,2546,2548,2833,2834,2836,2832,2854,2858,2861,2842,2533,2378,2380,2388,2395,2398,3237,3238,2403,3350,2382,2383,2376] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [1457,1458,2197,2203,2206,2208,1456,1488,1460,1461,1455,2207,2213,2219,935,937,1459,934,947,2220] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [2811,2812,2750,2555,2325,2327,2540,2751,2353,2354,2324,2441] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [1387,1389,1425,1358,1360,1318,1361,1297,1414,1423,1390,1473,1474,1003,1004,1223,1000,999,1222,1224,1013] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [3948,3952,3960,3925,3926,3909,4269,4270,4262,4276,4277,4278,3538,3539] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [2527,2329,2331,2721,2733,2734,2736,2474,2477,2494,2528,2315,2312,2724,2726] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
