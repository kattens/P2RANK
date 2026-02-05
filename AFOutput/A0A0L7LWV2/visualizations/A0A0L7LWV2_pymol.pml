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

load "data/A0A0L7LWV2", protein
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

load "data/A0A0L7LWV2_points.pdb.gz", points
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
select surf_pocket1, protein and id [1651,1650,4537,4539,4571,4570,4233,4234,4206,4096,4114,4117,4884,4113,4115,4124,895,898,4265,1684,4264,1701,1703,1705,1709,4839,1699,1700,1702,4873,4856,4858,4859,4860,4562,4208,4285,4854,4869,4872,4881,4883,4857,4855,4270,4871,4848,4851,4597,4560] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.310,0.702]
select surf_pocket2, protein and id [819,929,1376,1377,1378,1379,1381,1971,1974,643,644,645,1375,627,1400,1402,1976,1977,1978,215,248,263,218,220,221,222,260,262,208,209,210,212,214,213,236,240,223,245,1422,1458,1432,1855,1828,1840,1428,1853,1854,1406,1423,1425,1407,1799] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.498,0.361,0.902]
select surf_pocket3, protein and id [522,524,523,527,533,881,884,936,891,893,899,933,1390,1958,558,560,561,562,555,556,900,902,4246,4248,1941,1887,1869,1871,510,504,506,508,507,4249,509] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.525,0.278,0.702]
select surf_pocket4, protein and id [4590,4591,4677,4678,5060,5061,4555,4554,4556,4519,5037,5030,5032,5033,5031,4509,4510,4511,5005,4342] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.851,0.361,0.902]
select surf_pocket5, protein and id [406,407,409,132,572,574,570,953,955,116,102,621,623,101,103,104,105,150,604,304,397] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.600]
select surf_pocket6, protein and id [4746,4857,4853,4855,4289,4850,4793,4741,4743,4744,4745,4722,4719,4858,4859,4860,4688,4288,4300,4713] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.596]
select surf_pocket7, protein and id [494,495,498,500,497,4776,4777,4778,4779,4770,4782,4747,4748,4294,4295,4298,4299,4296,4742,4769,4269] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.325]
select surf_pocket8, protein and id [3991,3992,3993,3961,4131,4123,4140,4080,4102,4121,4606,4916,4919,4914] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.478,0.361]
select surf_pocket9, protein and id [492,494,495,498,500,497,493,4275,4277,4298,4299,4269,4273] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.510,0.278]
select surf_pocket10, protein and id [4773,4360,4363,4736,4737,4372,4375,5128,4370,5153,4368,5115,5114,5116,4356,4365] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.831,0.361]
select surf_pocket11, protein and id [1616,4225,1618,1583,1585,1921,4224,1588,1920,1586,1589,4226,1919,1619,1620,1621,1623,4195] 
set surface_color,  pcol11, surf_pocket11 
   

deselect

orient
