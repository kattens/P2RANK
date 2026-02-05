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

load "data/C6KT74", protein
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

load "data/C6KT74_points.pdb.gz", points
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
select surf_pocket1, protein and id [18570,18140,18569,18162,18163,18152,18645,18647,18648,18649,18651,18655,17608,17611,17610,17612,17595,17614,18113,17735,17732,18119,17719,18133,18135,17629,17631,18546,18554,18544,18545,18172,18199] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [18792,18827,18829,17574,18813,18814,18189,18191,18190,18192,19077,19079,19080,19082,19083,19085,18817,17571,17573,17560,17564,17568,19137,18226,18227,18228,17548,17537,18188,17607,17572,17589,17590,18528,18530,18531,18546,18544,18794] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [17809,17810,17811,17596,17597,17617,17616,17832,18670,17835,18668,18669,17875,18654,18655,17753,17754,17582,17585,17591,18679,18516,18676,18677,18678,18533] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [18387,14431,18413,18416,18389,18391,14420,19542,14427,14429,18422,18424,17972] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [10867,1095,1097,1100,10566,10568,10570,10572,10564,1085,1086,1087,1088,1090,10557,10880,10881,10882,10883,10872,10877,10879,10871,10873] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [17728,8820,8773,8837,18090] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [12132,12133,12134,12135,12136,12138,12158,12127,12118,12119,12142,12144,12145,12146,12148,12150] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
