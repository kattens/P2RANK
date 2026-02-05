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

load "data/Q8IBS5", protein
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

load "data/Q8IBS5_points.pdb.gz", points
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
select surf_pocket1, protein and id [698,757,543,544,545,1084,1085,542,697,3798,484,486,501,3009,2978,3003,2980,3015,3775,3777,3772,3774,3776,3803,3804,3806,3807,3797,3809,3773,759,732,734,735,724,715,449,1070,1083,1069,468,482,467,3002,1072] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [605,608,599,602,654,598,600,603,1636,1214,1218,657,776,656,773,1048,1198,1203,762,763,764,781,1759,1760,1761,779,780,1248,618,610,612,617,1749,1752,1754,1757,1753,1609,1637,1621] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [1005,1057,3094,3599,3601,3604,1737,3093,1654,3022,3637,3061,3025,3027,3030,3031,1011,1054,1055,1056,2997,1052,1077,1037,3035,1206,1205,3020] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [626,630,632,633,634,635,636,637,1760,1761,1774,903,905,1776,941,909,796,913,878,837,795,875,877,1783,1782] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [1174,1149,1151,1153,787,788,665,519,664,1125,517,527,526,679,567,568] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [2743,2724,2725,2744,3126,3127,3128,1429,1430,1432,2726,2728,1402,1403,1431,1438,1439,3130,3131,1440,1400,1401,1709] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [3010,3012,3020,3028,756,759,732,734,735,738,724,3009,3003,3015,3777,698,721,723,1074,1077,3018] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [3247,3148,3250,3583,2848,2826,2849,3488,2827,3278] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
