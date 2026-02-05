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

load "data/Q8I719", protein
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

load "data/Q8I719_points.pdb.gz", points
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
select surf_pocket1, protein and id [5498,5499,5496,4837,4836,4986,4985,5506,4763,4764,5513,4390,4446,5414,4392,4558,5008,4991,6607,5022,6598,4966,4728,4574,4575,4576,4964,4967,4571,4444,4447,4557,4568,4559,5501,5505,4387,4389,6613,6616,5033,5387,5415,5497,5025,5031,5023,5399,4394,4397,4408,4401,4409] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [5756,5757,6255,6257,5780,6294,6296,6297,6298,6299,6254,6256,6259,5555,5730,5731,5741,5742,5745,5748,1489,1514,6264,6265,6266,6260,2166,5569,5575,5577,5580,5728,1518,1516,1517,1308,1309,5312,1458,1460,1493,6305,6311,1494,1495,1483,1461,5566,5554,5277,5279,5750,5278,5282,5285,5286,5290,6324,6334,6336,5251] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [978,983,987,990,5979,5962,961,918,917,696,964,966,974,695,1068,848,1083,849,1067,1061,1063,1064,976,977,992,975,1053,1036,1042,1048,1058] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [4426,5518,4428,4429,4412,4691,4670,4694,5520,4629,4665,5502,5504,5519,5521,5503,5505,5358,5526,5618,5524,5354,4703,4729,4575,4576,4696] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [5254,5292,6371,5232,6455,6472,3348,5231,6494,6456,6454,5252,5253,5228,3336,3335,3337,3350,5229,4801,5258,5262,4804,5291,5293] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [1768,2006,2007,2010,2011,1913,1919,1920,1921,1922,1925,1933,1909,1910,1936,1996,1978,1987,1991,1993,2001,1977,1899,1856,1890,1901,2026,1842,1857,1769,1928] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [3953,3957,3958,3937,3947,3954,3874,3787,3714,3715,3927,3855,3856,3563,3942,3946,3865,3866,3867,3871,3858,3879,3801,3836,3845,3847,3851,3971] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [4582,4356,4455,4567,4456,6719,4315,4580,4957,4960,4933,4935,4937,4910,4431,4440,4934,6741,6717,6718] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [5719,5722,489,5724,5580,1271,5720,6266,1267,1294,1296,1297,531,532,506,1298,1540,1542,1537,1528] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [5010,4995,5480,5000,5427,5431,5432,5016,5437,5438,4217,4222,4188,5439,4226,4191,4194,4257] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
