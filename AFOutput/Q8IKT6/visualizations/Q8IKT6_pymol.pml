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

load "data/Q8IKT6", protein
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

load "data/Q8IKT6_points.pdb.gz", points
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
select surf_pocket1, protein and id [4460,4463,4465,4464,4468,4470,4471,4472,3506,3507,3508,3386,3389,3783,3706,3707,3388,3927,3343,3349,3672,3954,3933,4383,4384,3330,3334,3490,3945,3947,3329,3331,3336,3974,3975] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.333,0.702]
select surf_pocket2, protein and id [3964,6094,6097,6105,2347,2349,2350,2351,2354,6067,6090,6125,3475,3477,3479,2348,2363,2364,2345,2362,6194,6195,3470,6070,2333,3137,6135,6136,3965,4406,4407,4408,3471,3472] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.443,0.361,0.902]
select surf_pocket3, protein and id [809,986,980,984,1012,737,738,792,830,828,930,719,735,969,970,971,972,973,974,979,929,793,790,120,136,137,720] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.463,0.278,0.702]
select surf_pocket4, protein and id [6057,3936,5573,6061,4400,4447,4448,3768,3767,5615,3755,3756,6092,6093,6094,4396] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.741,0.361,0.902]
select surf_pocket5, protein and id [6068,6069,6104,6153,6174,6345,6347,6076,6155,5776,6348,6349,6358,6368,5742,5743,6042,5745,5749,5774,6078,5744,5738,5740,5741] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.694,0.278,0.702]
select surf_pocket6, protein and id [3366,3368,3369,3602,3601,3634,4485,4486,4487,4488,4493,4494,4495,1269,3523,3673,3647,3349,3352,3358,4327,4323,4469,4471,4472,3507,3508,3524] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.757]
select surf_pocket7, protein and id [3189,2383,2388,6216,2379,3415,2377,6225,3460,3461,6210,3414,3285,3226,3227,3430,3432] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.475]
select surf_pocket8, protein and id [3790,6060,5615,3741,3743,3744,3746,3792,3752,3759,5506,5514,6028,5653,5655,6052,5651,3740,5505,5508,5613,5614,6061,5610] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.459]
select surf_pocket9, protein and id [4204,5340,5440,4227,5342,4205,5339,5391,5337,5389,5338,5525,5528,5434,5436,5438,4170,4172,5439,5387,5429,5446] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.318,0.278]
select surf_pocket10, protein and id [3358,4368,4327,4343,4344,4614,4472,4493,4494,4608,4607] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.561,0.361]
select surf_pocket11, protein and id [6028,6016,5652,5653,5655,6018,5650,5651,5647,5649,6021,5725,5726,3740] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.553,0.278]
select surf_pocket12, protein and id [101,746,625,626,838,727,652,728,654,586] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.859,0.361]
select surf_pocket13, protein and id [2499,3129,2524,3149,3151,3168,2372,2523,2487,2491,3170,3146,3064] 
set surface_color,  pcol13, surf_pocket13 
   

deselect

orient
