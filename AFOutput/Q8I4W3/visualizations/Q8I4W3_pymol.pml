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

load "data/Q8I4W3", protein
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

load "data/Q8I4W3_points.pdb.gz", points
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
select surf_pocket1, protein and id [3490,4139,5810,3545,3547,3548,3656,4088,4137,4507,4534,4614,4615,4619,4138,4533,3488,3493,4111,4094,5803,5808,5813,5798,4140,4160,4163,4506,4508,4519,4510,3495,3498,3502,5848,5849,3500,3508,3507,4623,3673,5816,5820,4155,32,61,4157] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [3777,4621,4622,4623,3524,3526,3528,3673,3674,3836,4636,4637,4638,4639,3802,4644,4645,4642,4646,3690,3517,3520,3798,3811,3511,3514,3516,4519,4478,4494,4474,4495,62,4768,3508,4620] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [5003,5004,5005,5006,22,24,25,5049,5048,4159,4156,4158,63,5043,5033,23,26,4509,4510,4511,64,4767,4783,4784,4794,4782,4186,4183,4185,4189,4190,4194] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [5502,4411,4375,4376,4377,4415,5475,3909,2675,2677,2669,2671,5628,4352,4378,4379,4381,4385,4387,2641,4423,2639,2638,2668,4355,2702,2703,2700,2662] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [3652,3966,3980,3983,3632,6151,3613,6123,3395,3589,3606,3610,3397,6148,6149,3374,6139,6137,3630] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [60,62,4775,4783,4784,4774,83,85,86,88,89,4772,49,51,53,63] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [4883,4720,4721,4884,4872,5389,5390,5391,4885,4887,4896,4899,4890,5433,5435,5436,5437,5438,4691] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [4651,4659,4660,4661,4741,4743,3801,3804,4643,4470,4755,3803] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [4295,5664,4265,4289,4291,5575,5620,5665] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [2513,2516,2522,6067,3815,3817,3818,3819,3854,3855,2544,2547,2550,3847,6075,2545,6079,2542] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
