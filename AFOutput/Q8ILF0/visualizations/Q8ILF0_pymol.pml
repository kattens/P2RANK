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

load "data/Q8ILF0", protein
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

load "data/Q8ILF0_points.pdb.gz", points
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
select surf_pocket1, protein and id [238,239,876,250,251,288,243,863,864,272,273,274,674,1327,406,407,408,556,1325,1226,1250,1251,866,241,391,822,824,849,235,857,287,285,673,823,825,820,1229,1233,1235,1330,1334] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [1347,512,515,491,1332,1333,1334,262,264,266,268,270,265,267,492,493,490,407,408,557,425,526,424] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [2868,2838,2835,2837,2857,2862,2863,2865,2867,2900,3706,3708,3710,3783,3785,3786,3707,3709,3712,3692,3693,3784,3701,3704,2798,2860,2861,3804,3802,2828,2797] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [1604,1603,1481,1463,1462,1464,1570,1572,1575,1657,1183,1182,1189,1356,1357,1196] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [708,695,696,697,704,700,354,355,184,187,327,329] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [647,651,1086,5044,2581,2583,2584,1020,5042,2585,2559,5059,1047,2539,659,1291,1293,1295,1296,1022,1059] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [2618,2620,2621,2625,3550,3549,2614,2633,2634,2615,626,3548,609,1118,1120] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [1212,1524,1527,1562,1564,893,1225,1227,890,891,892,894,1552] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [2808,3654,2803,2807,3653,2831,3610,3613,3614,3693] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
