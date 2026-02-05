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

load "data/Q25883", protein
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

load "data/Q25883_points.pdb.gz", points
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
select surf_pocket1, protein and id [329,788,792,798,353,355,672,673,666,918,919,787,1329,674,664,665,737,789,790,791,702,705,704,706,3448,917,304,305,306,301,302,303,307,325,310,644,1058,1326,1346,661,663,662,1089,943,775,735,734,940,783,941,785,3445,932,936,276,942,951,952,745,958,962,964,3428,950] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [974,998,129,1180,1203,977,763,127,128,92,765,1187,1188,1190,1195,1196,1197,1199,1201,749,758,748,750,93,1211,1213,1198,743,1164] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [4640,4643,4644,4645,5086,4231,4618,4621,4605,4229,5089,5087,4615,4617,4518,4522,4523,4492,4524,4512,4515,4514,5120,5123,5125,5097,5105,5104,5112,4521,4539] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [4459,4271,4273,4446,4452,4063,4003,4004,4005,4430,3764,3776,3768,3773,3777,3806,4460,3980,4062,4483,3840,3993] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [5691,5693,5699,5697,4933,4934,5700,5574,5576,5920,5931,5937,5938,5702,5720,5722,5692,5571,5572,5573,5757,5760,5548,5698,5614,5634,5685,5688,5694,5575,5579,5604,5606,5613] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [5132,5658,5660,5134,4244,4248,4285,4292,4286,5640,4257,4259,4251,4256,5163,5138,5655,4635,4313,4328,4330,5657,4239,5648] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
