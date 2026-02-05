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

load "data/Q8IIL5", protein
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

load "data/Q8IIL5_points.pdb.gz", points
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
select surf_pocket1, protein and id [4138,3177,4142,3178,4144,4146,3599,3596,3597,3598,4050,4049,3162,3604,3592,3594,3006,3007,3008,3058,3060,3061,3004,3622,3179,4145,3019,3649,3655,4022,4023,3646,3003,3683,4034,3010,3012,3014,3463,4136,4139,4140,3635,3623,3627,3621] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [3808,3810,3812,3846,3848,3838,3839,3840,4100,3803,3806,1497,1527,1531,1555,4099,3783,5624,5632,5635,5617] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [3035,3036,3037,3039,3179,4145,3040,3046,3033,3300,3194,3242,3272,3193,3038,3267,3178,4146,4156,4158,4159,4164] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [2507,2525,2528,2539,3672,3675,4010,4011,4024,4025,4026,4560,4296,4298,4009,4309,4311,4275,4277,4278] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [3749,5210,5217,5221,3747,3746,3730,3756,3759,3761,3765,3766,1573,1575,1579,1585,5208,5214,5216,3719,3734] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [3438,3434,3435,3873,3897,3900,3433,3938,3936] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
