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

load "data/Q8IL26", protein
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

load "data/Q8IL26_points.pdb.gz", points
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
select surf_pocket1, protein and id [12527,12529,12531,12758,12510,12837,12838,12839,12759,12841,12509,12511,12473,12774,12463,12464,12465,12466,12468,12843,12844,12352,12550,12549,12565,12722,12723,12891,12737,12696,12897,12681,12211,12207,12209,12205,12201,12203,12204,12237,12331,12333,12334,12181,12160,12914,12366,12405,12404,12851,12890,12850,12440,12438,12439,12182,12923,12926,12927,12964,12966,12967,12893,12179,12180,12700,12698,12823,12825,12770,12772,12773,12806,12811,12547,12919,12917,12916,12915] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.361,0.702]
select surf_pocket2, protein and id [5115,3353,3355,3324,3354,3356,3357,5113,3855,3619,3329,3332,3333,3360,3364,3839,5112,3693,3695,3696,3698,3837,5111,3849,3852,3618,3713,3334,3322,3295,3567,4281,4282,3372,3373,4279,4275,4280,3569,3554,5135,4264] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.373,0.361,0.902]
select surf_pocket3, protein and id [3702,3704,3814,3705,5178,5176,3649,3652,3653,3650,3648,3654,3655,5605,5579,5606,5607,5706,5707,5709,5711,5712,5713,5197,5603,5212,5588,5164,4185,5159,5158,5185,5181] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.380,0.278,0.702]
select surf_pocket4, protein and id [9281,9935,9921,9922,9923,9924,9928,9938,9936,10722,9964,10726,9347,9341,9345,9930,9949,9958,10725,10719,10720,10693,9309,9308,9310,9311,9312,9337,10763,10717,10762] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.600,0.361,0.902]
select surf_pocket5, protein and id [1238,1240,1242,1236,696,678,711,897,679,680,681,683,932,670,672,673,674,676,1285,1237,1280,1284,1275,1281,1253,1256,688,580,1187,1185,564,689] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.557,0.278,0.702]
select surf_pocket6, protein and id [8000,8001,8002,8036,8034,8035,9606,9402,9403,9579,9547,7975,7977,9369,7972,7979,9365,9336,9545,9427,9359,9604,9401,9601,9573,9428] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.831,0.361,0.902]
select surf_pocket7, protein and id [7938,7975,9369,9368,9299,9300,9301,9302,9303,9304,7902,7935,7937,9234,9288,9329,9260,9297,9259,9261,9263,7929,7931,7934,7967,7966,7968] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.667]
select surf_pocket8, protein and id [12061,11997,11998,11999,12749,12751,11986,11988,12801,12060,12063,12042,12028,12538,12540,12542,12535,12537,12746,12539,12541,12520,12766,12765,12324,12327,12557,12342,11980,11982,12106,12340] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.741]
select surf_pocket9, protein and id [12211,12213,12215,12675,12679,12680,12682,12662,12671,12565,12244,12239,12241,12243,12636,12564,12271,12635,12570,12575,12576,12578,12715] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.486]
select surf_pocket10, protein and id [11545,11547,11549,11586,11548,11486,11506,11498,11500,12230,11519,11522,12231] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.514]
select surf_pocket11, protein and id [3810,4213,4216,4218,5151,271,4225,4229,4214,3791,3808,3772,3774,3599,3588,3542,3545,3745] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.310]
select surf_pocket12, protein and id [6691,6543,6544,6531,5397,6629,6656,6628,6652,6662,5398,6584,6532,6586] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.435,0.361]
select surf_pocket13, protein and id [492,494,497,774,499,313,318,316,317,771,778,779,781,769,770] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.427,0.278]
select surf_pocket14, protein and id [6092,6095,6097,6100,6298,6300,6328,6332,6357,6358,6295,6304,6105] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.667,0.361]
select surf_pocket15, protein and id [9123,9125,9095,9096,7620,7630,3722,3626,3627,3628,9098,9097,3737,3738] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.608,0.278]
select surf_pocket16, protein and id [5342,5671,7808,7806,5276,5277,5278,5279,7800,7771,7773,7796] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.894,0.361]
select surf_pocket17, protein and id [5143,5718,4206,4209,3830,3832] 
set surface_color,  pcol17, surf_pocket17 
   

deselect

orient
