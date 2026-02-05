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

load "data/5DYK.pdb", protein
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

load "data/5DYK.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [6105,6107,5067,5069,5573,6145,6147,5065,5066,5100,6108,6115,6066,6071,1275,1276,1277,6109,1278,1243,1244,1267,1271,1274,1265,6135,5037,5073,5074,5078,5523,5534,5535,5538,5353,5362,5549,5550,1299,1301,6078,1300,5368,5371,6065,6067,6068,6070,5521,5542,5543] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [5202,5203,4802,5293,5291,5294,5301,5302,4193,6413,6424,6416,6418,4772,4775,4337,4346,4350,4753,4754,4226,4611,4612,4613,4758,4495,5303,5295,5296,4529,4530,4734,4735,4736,4352,4353,4354,4227,4189,6428] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [752,753,764,747,833,745,713,819,829,831,840,841,836,842,774,845,846,861,662,663,698,523,522,5747,5765,5748,763,769,815,771,756,765,770] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [5515,5516,366,5517,1081,367,1047,1050,1051,1079,1080,1324,342,5513,5521,5512,6078,1297,1300,1086,1089,5371,1290,1310,1314,1320,1325,1319,1318] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [3670,3657,3658,3661,3674,3734,3739,3744,3730,3637,3667,3668,3669,3650,3357,3760,3773,3759,3749,3603,3516,3517,3754,3675,3676,3586,3587] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [6272,6288,6311,6270,6271,6282,3119,3120,3121,3122,5047,5049,4577,4579,3123,3133,3135,5044,5080,5081,5042,5016,5020,5040,5041,6182] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [1693,1711,1714,1710,1689,1690,1778,1773,1775,1768,1783,1784,1788,1787,1622,1448,1699,1703,1704,1705,1759,1782,1763,1754,1803,1638,1550,1405,1685,1682,1669,1679] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [5216,5217,5236,5220,5232,4026,5245,5244,5246,5219,5277,5278,3993,3998,3995,4028,4061,4023,4767,4762,4759] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [937,938,979,984,1010,394,395] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
