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

load "data/Q25869", protein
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

load "data/Q25869_points.pdb.gz", points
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
select surf_pocket1, protein and id [301,303,302,329,798,353,355,674,644,1326,1329,661,672,673,663,664,665,789,791,792,811,702,666,1089,704,705,706,662,310,307,745,958,775,733,735,739,740,734,737,788,738,783,787,919,940,941,975,932,942,943,950,3429,276,304,305,952,955,951,306,1346,962,3409] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [1164,1180,1211,1213,129,974,977,749,750,763,127,128,92,93,1195,1196,1199,1203,1197,1198,1201,765,998,1187,1188,1190] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [5067,5068,5078,5070,4625,4626,4621,4624,4631,4586,4591,4595,4599,4528,4496,4473,4210,4212,4497,4503,4505,5086,5101,5106,5104,4502,4495,4499,4520] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [4440,4433,4044,3787,3821,4441,3749,3961,4043,4464,4427,4411,3984,3979,3982,4254,3745,3754] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [5107,5110,5640,5635,4225,5620,5637,5638,4237,4238,5115,5119,4229,4232,5113,5144,4220,4273,4267,4266,4311,5628,4309,4614,4616,4617,4292,4294] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [1548,1547,1556,1557,3177,228,210,3068,3189,3196,3202,237,3433,3435,3436,3437,3438,3184,3173] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [4914,4915,5555,5559,5917,5614,5584,5592,5593,5918,5702,5594,5740,5674,5678,5677,5679,5680,5681,5682,5665,5668,5671,5673,5704] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [4523,3955,3976,3978,4426,4489,3818,4463] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
