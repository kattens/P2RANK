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

load "data/Q8I4Y6", protein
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

load "data/Q8I4Y6_points.pdb.gz", points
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
select surf_pocket1, protein and id [5579,5379,5412,5413,5536,5539,1389,5540,5378,1388,5380,1365,1362,1400,4812,1351,1352,1353,4814,5571,5575,4816,4834,5602,5577,5581,1298,5541,4807,4811,4808,5580,5601,5608,5356,5357,5358] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [6381,6417,6411,6412,6422,4458,4459,4461,4463,6380,6414,4471,4485,4486,6383,4487,5757,5768,5770,5689,5014,5690,5050,4468,5023,5025,5046,5048,5052,5054,5056,5065,5754,5727,4988] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [5248,5271,3988,3990,5935,4017,4018,4020,5927,5960,4019,3979,3981,5238,5240,5241,5902,5226,5227] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [1712,1715,1716,3943,1711,1713,3978,5989,3941,1709,1734,1735,1737,3975,3965,3967,3971,3972,3966,1681,1683,4008,4007,4010] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [3920,3923,3890,3894,3896,3932,5337,5338,5340,3793,3801,3804,3853,3855,3852,3849,3851,3854,3857,5341,5342,4723,3806,3808] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [3723,4620,4622,4658,3756,4649,4767,3755,3757,3764,3766,3768,3809,4783,4784] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [4531,4533,6349,6382,6384,6387,4529,4502,4906,6364,6367,6347,6348,6356,6362,6365] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
