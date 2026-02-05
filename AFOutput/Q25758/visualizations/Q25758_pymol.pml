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

load "data/Q25758", protein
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

load "data/Q25758_points.pdb.gz", points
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
select surf_pocket1, protein and id [869,876,1226,864,1251,863,251,556,824,825,1334,406,407,408,1325,262,1250,849,862,866,857,823,673,674,822,1235,1330,1327,288,285,287,235,238,239,250,391] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [2818,2828,2829,2831,2833,2834,2835,2837,2838,2863,2865,2867,2898,2795,2797,2798,2803,2807,2808,2819,3691,3693,4045,2799,2801,2860,2861,2900,4043,2670,3637,3640,3639,3654,3655,2671,3701,3704,3707,3783,3784,3785,3786,3709,3710,3712,3727,3787,3789,3791,3692,4040,4042,4037,4038,3788] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [512,491,526,262,264,266,492,493,265,267,268,270,490,488,557,1334,407,408,1333,1355,1197,1356,515,519,1347,1348,424,430] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [696,697,184,187,704,706,708,700,699,354,329] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [910,867,1261,1263,947,1268,1271,909,956,1257,1287,944,945,991,992] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [1527,1562,1225,1227,1218,1221,1222,1564,892,893,894,1548,1552,890,1772] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [1189,1481,1655,1657,1480,1409,1185,1462,1370,1373,1470,1368] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [2878,2879,2883,3598,2843,3596,2907,597,3581,2874,2876,2865,2867,2868,2869,2873,2904,2906] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [1265,1313,1314,829,851,838,1293,1294,1297] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
