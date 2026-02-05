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

load "data/Q26018", protein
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

load "data/Q26018_points.pdb.gz", points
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
select surf_pocket1, protein and id [5615,6057,6059,6061,5613,5614,3937,3936,4448,6060,3787,3756,3759,5515,5580,3758,3774,3746,6052,3790,6028,3792,5653,5652,5651,5655,3741,3740,3738,4400,4428,5559,4447,6092,6093,4396,5574,5573,3942,3965,3767,3768,6094,6097] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [6353,6350,6351,6152,6153,6155,5742,6347,6345,6349,6368,6069,6070,3450,5776,6068,3438,5774,5775,3459,3462,5740,5771,5773,5741,5805,6173,6174,6193,6189,6191,6324,6211,6330,6186,6326,6328,6331,6329,6076,6078,6156,5743,6045] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [3475,3477,3479,3946,6094,6097,6091,6089,2354,6105,3472,3471,3470,6067,4407,6090,4408,3944,3964,3962,2347,2361,2363,2364,6192,6194,6195,2358,2349,2350,2351,6172,3178,3457,2380,6069,6070,3160] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [4464,4472,4383,4384,4463,3329,3331,3335,3336,3330,3332,3334,3388,3389,3490,3950,3975,3954,3343,3349,3506,3507,3927,3783,3508,3706,3707] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [3170,2523,3169,2387,2421,2423,3185,2703,2712,2713,2714,2463,2411,2413,2490,2491,2679,2464,2499] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [3189,2376,2377,2379,6210,6209,6211,3226,3227,2385,3285,3414,3460,3461,3458,3415,2380,3192] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [5454,5463,5464,5465,5594,5621,5622,5520,5581,5582,5590,5577,5495,5623,5625,5627,5532,5538,5524,5526,5539,5543,5534] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
