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

load "data/C6KSZ6", protein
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

load "data/C6KSZ6_points.pdb.gz", points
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
select surf_pocket1, protein and id [4826,4825,5002,5033,5034,4822,4824,4823,4265,4300,4298,4999,5001,5003,4974,4337,4333,4336,4339,4341,4815,4820,4813,4843,4846,4848,4842,5026,5058,4652,4654,4655,4679,4680,4688,5059,4547,4348,4711,4707,4709,4712,4714,4710,4297,4301,4306,4308,4264,4557,4273,4275,4277,4851,4852,4854] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.310,0.702]
select surf_pocket2, protein and id [890,4234,4236,913,4226,4230,4231,4244,4238,4237,4239,1717,1721,1743,1745,1746,1719,1709,1710,1711,903,906,1713,1691,1692,1659,4199,1708,1689,4083,1747,4262,4258,4249,4250,4556,4245,4247,4498,4494,4496,4497,4563,4062,4526,4528,4557,4553,4518,4521,4517,4523,4524,4959,4962,4964,4957,4960,4970,4972,518,520,510,517,500,501,490,491,497,503,504,4255] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.498,0.361,0.902]
select surf_pocket3, protein and id [260,263,262,1440,208,210,215,218,1466,209,235,652,220,221,222,223,224,245,248,219,212,635,1408,1410,1421,213,233,236,240,651,653,1984,1985,1986,1979,1980,1982,937,1411,1414,1415,1385,1394,1836,1848,1862,1863,1436,1430,1431,1432] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.525,0.278,0.702]
select surf_pocket4, protein and id [3216,3602,3604,3598,2250,3606,3611,3220,3218,2217,2220,2221,2222,2249,2251,3174,3184,3186,3187,2081,3176,3212,3214,3215,3217,3175,3178,3603,2082] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.851,0.361,0.902]
select surf_pocket5, protein and id [2004,2005,2006,653,1985,1986,789,790,794,795,792,828,1996,1807,1824,237,652,236,238,240,242,800,671,673] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.600]
select surf_pocket6, protein and id [941,944,513,892,948,526,527,566,568,569,570,571,573,1966,1398,1393,964,583,584,908,512] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.596]
select surf_pocket7, protein and id [578,468,577,579,582,580,121,440,612,129,131,631] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.325]
select surf_pocket8, protein and id [5059,4651,4547,4548,4549,4620,4648,4653,4576,4543,4574,4619,4577,4626,5026,5057,5058] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.478,0.361]
select surf_pocket9, protein and id [4962,4964,4960,4970,4996,4255,4259,4966,4971,4969,4262,4257,4258] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.510,0.278]
select surf_pocket10, protein and id [4678,4680,4643,4475,4522,4307,4485,4274,4520,4474] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.831,0.361]
select surf_pocket11, protein and id [3217,3247,2085,2113,1795,1794] 
set surface_color,  pcol11, surf_pocket11 
   

deselect

orient
