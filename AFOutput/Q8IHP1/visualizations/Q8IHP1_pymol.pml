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

load "data/Q8IHP1", protein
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

load "data/Q8IHP1_points.pdb.gz", points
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
select surf_pocket1, protein and id [5134,5112,4810,5173,4559,4533,4555,4566,4808,4587,4588,3463,3465,4896] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.353,0.702]
select surf_pocket2, protein and id [3567,5235,4498,4500,4499,4526,4532,4534,4558,4559,5174,5196,5198,5199,5171,3598,5261,3498,3522,3495,3526,3565,3499,3500,5163,5166,3501,3566,4451,4483,4481] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.388,0.361,0.902]
select surf_pocket3, protein and id [10523,9814,10498,10871,10895,10879,10485,10473,10491,9812,9817,9870,9831,9832,10858,10859,10842,10967,10969,10970,10155,10971,10450,9995,9996,9997,10964,9869,9982,10451,10469,10472,10456,10894,10963,10961] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.396,0.278,0.702]
select surf_pocket4, protein and id [5071,5073,4649,4651,5102,3464,5138,3447,3424,4614,4616,4615,4638,4640,3449,3451,5104,4591,5072,5074,5106,4589,5064,5065,5067,5045,5103] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.631,0.361,0.902]
select surf_pocket5, protein and id [9479,9481,9514,9516,9517,9491,9005,9023,9004,9059,9061,8963,8965,8967,8968,9062,8945,9080,9480,9483,9453,9455,9456,9457,9056,9114,9459,9083,9086,9027,9484,9026,8989,8991,8993,8951,8992,9521] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.584,0.278,0.702]
select surf_pocket6, protein and id [9703,9705,10385,9782,10431,9744,9748,9761,10367,10383,10381,9760] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.875,0.361,0.902]
select surf_pocket7, protein and id [3623,3625,4384,5260,4450,5235,3624,5261,5233,5231,3589,3565,4382,4414,4415,4417,4448,4447,4409,4451,4483,4481,5234,5267,5268,5293,5295,4421] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.627]
select surf_pocket8, protein and id [1010,1008,1009,1012,1013,1144,1464,1466,1443,1444,982,983,1143,1441,1156,1158] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.682]
select surf_pocket9, protein and id [3652,3623,4383,4384,4385,3648,3658,3624,5318,5319,5293,5295,5356] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.439]
select surf_pocket10, protein and id [8510,8531,8533,8535,8499,8497,8498,9130,9170,9131,8537,9155,9157] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.439]
select surf_pocket11, protein and id [9870,9831,9832,9835,9850,9839,9840,9841,9842,10967,10969,10970,10155,10971,9996,9997,10152,9853,10151] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.310,0.278]
select surf_pocket12, protein and id [9122,8624,8626,9143,8647,9118,9119,9152,8537,8538,9149,8576,8577,9156,9150] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.522,0.361]
select surf_pocket13, protein and id [849,856,857,860,861,974,976,1002,1005,884,886,888,887,1073,1013,1068,1069,1070,1071,863] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.502,0.278]
select surf_pocket14, protein and id [4945,4948,4949,4950,4987,4944,4951,4758,4760,4797,4761,4952,4723,4722] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.765,0.361]
select surf_pocket15, protein and id [4957,4959,5042,5078,4721,5000,5041,5001,4984,5006,5007,4955,4733,4735,4983] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.690,0.278]
select surf_pocket16, protein and id [11634,11807,11463,11604,11822,11819,11629,11627,11626,11635,11777,11779,11632] 
set surface_color,  pcol16, surf_pocket16 
   

deselect

orient
