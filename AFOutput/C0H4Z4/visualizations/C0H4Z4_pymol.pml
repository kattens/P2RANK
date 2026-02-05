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

load "data/C0H4Z4", protein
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

load "data/C0H4Z4_points.pdb.gz", points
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
select surf_pocket1, protein and id [12996,12998,12997,12999,12855,12892,11337,11373,11301,13010,12963,12966,12859,12857,12886,13055,13054,11456,11452,11454,11487,11491,13028,11461,11463,11365,11362,11395] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.412,0.702]
select surf_pocket2, protein and id [5011,5015,5008,5009,4997,5003,4999,5001,5436,4393,4397,5042,5475,5445,5449,4975,4447,4445,4966] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.361,0.478,0.902]
select surf_pocket3, protein and id [14304,14305,14306,15412,15439,15476,15413,15403,15404,15406,15408,15409,15410,15411,15239,15380,15434,14012,14293,14294,14333,15260,15261,13991,14244,14271,15277,14270,15370,14049,14051,14052,15437,15371,15374,14277,14245,14276,14273,14018,14011,14017,14022] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.278,0.333,0.702]
select surf_pocket4, protein and id [4268,4270,5425,5427,5462,5430,5402,5403,5018,5434,5435,5043,4298,4305,5051,4251,4253,4255,4257,4261,5406,5053,5079] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.361,0.380,0.902]
select surf_pocket5, protein and id [9266,7150,7157,8958,9338,7118,7143,7149,9240,7145,8957,9264,9265,8933,9236,9273,9275,9274,7144,7147,9241,9242,7176,7179,7182,9291,7121,9209,9267,9203,9207,9262,9263,9206,7119,9195,9202,9205,7089,7090] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.302,0.278,0.702]
select surf_pocket6, protein and id [11668,11670,11677,11679,11152,11146,11148,11149,11150,11189,12124,11188,11190,12123,11600,11627,11629,11630,11626,11181,11215,11673,11669,11707,11701,11703,11705,11711] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.435,0.361,0.902]
select surf_pocket7, protein and id [3812,3818,3817,4825,4786,5517,4823,4523,3858,4780,4783,4784,4787,3819,3827,3831,3789,5588,5581,5579,5542,5544,5554,5553,3788,5580,4557,4558,4559,4752] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.376,0.278,0.702]
select surf_pocket8, protein and id [10489,12256,12292,13063,10458,10459,12290,12291,12785,10490,12818,12817,12819,12860,12781,13028,11462,11459,11463,13059,13061,13089,13090,13060,13096,12326,10513,10514,10515,10486,12229,12230,12266,11499] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.533,0.361,0.902]
select surf_pocket9, protein and id [238,2452,2463,235,2461,518,203,205,209,211,249,244,540,542,544,545,590,592,593,551,599,242,601,506,508,512,543,483,517,519,274,2429,2451,272,2431,2430,2462] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.451,0.278,0.702]
select surf_pocket10, protein and id [14585,14586,14587,14543,14578,14579,15122,15126,15103,15105,15124,14540,14542,14610,14612,15080,15104,15054,15016,15017,15044,15047,15468,15020] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.631,0.361,0.902]
select surf_pocket11, protein and id [5412,5413,5447,5011,5013,5014,4983,4984,3988,5387,5420,3953,3955,3975,3980,4894,4896,4930,4897,4929,4936,3986,3951] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.529,0.278,0.702]
select surf_pocket12, protein and id [10417,12706,13203,13313,13315,13316,10383,13294,10390,10063,10064,10065,12684,12704,13344] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.725,0.361,0.902]
select surf_pocket13, protein and id [13884,14661,15583,15584,15585,15557,15555,15550,15547,13953,13911,13916,14914,14915,14916,13951,13921,15530,14660,14887,14889,14873,14694,13914] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.604,0.278,0.702]
select surf_pocket14, protein and id [11827,12141,11825,11826,12077,12098,12101,12108,11843,12080,10994,10996,10997,10999,11001,11003,11745,11779,12110,10954,10956,10960,10961,10963,10955,12102,10965,12140,12139,10931,10928,10930,10932,10933,10935] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.824,0.361,0.902]
select surf_pocket15, protein and id [7654,7655,8456,8422,8455,8425,7684,8496,8450,8452,8454,7728,7727,8443,8448,7682,7683,7687,7685,7674,7675,7714,7718,8483,8444] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.678,0.278,0.702]
select surf_pocket16, protein and id [6188,6190,6191,4630,4632,4634,6305,6313,6318,6332,6345,6374,6373,6171,6172,4750,4751,4752,4778,6380,6347,6349,6350,4597,4731,4734,6202,6203,4659,6189,6204] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.361,0.878]
select surf_pocket17, protein and id [4298,4300,4305,4329,4365,5464,4330,4354,5434,5435,4397,4398,4304,5427,5462,5430,5433] 
set surface_color,  pcol17, surf_pocket17 
set_color pcol18 = [0.702,0.278,0.647]
select surf_pocket18, protein and id [3683,3687,3714,3710,3713,3722,3723,3688,6480,6481,6521,6519,6054,6055,6508,6506,6471,6503,6476,3680,6017,6014,6018] 
set surface_color,  pcol18, surf_pocket18 
set_color pcol19 = [0.902,0.361,0.780]
select surf_pocket19, protein and id [14171,14172,14211,14212,14169,15341,15342,14093,14080,14089,14094,14115,14116,14121,14148,15374,15373] 
set surface_color,  pcol19, surf_pocket19 
set_color pcol20 = [0.702,0.278,0.569]
select surf_pocket20, protein and id [3783,6133,6408,6380,6381,6382,6129,6172,4752,6376,6378,6379,3756,3794,5610,5611,6415,6416,6383,3755,3789,3791,3781,3782,3816,3817] 
set surface_color,  pcol20, surf_pocket20 
set_color pcol21 = [0.902,0.361,0.682]
select surf_pocket21, protein and id [10590,10594,10622,10623,10624,10943,10593,10905,10931,10930,10935,12128,12131,12132,12096,12099,10965,10967,12169,12140,12138,10963,12100,12141,12101] 
set surface_color,  pcol21, surf_pocket21 
set_color pcol22 = [0.702,0.278,0.494]
select surf_pocket22, protein and id [12254,11262,11263,11264,11265,12220,12221,11260,11266,11238,11239,11236,11237,11234,11235,12243,11304,11273,11267,12284,12286,12285,13029,12255,13025] 
set surface_color,  pcol22, surf_pocket22 
set_color pcol23 = [0.902,0.361,0.588]
select surf_pocket23, protein and id [4164,4163,4198,5332,5359,5321,4081,4082,4139,4170,4172,4066,5358,5360,5361,5364,4199,4065,4048,4050,4042,4061,5326,5356,5325,5318,5320] 
set surface_color,  pcol23, surf_pocket23 
set_color pcol24 = [0.702,0.278,0.420]
select surf_pocket24, protein and id [12175,12202,12210,12239,12137,11114,11115,12177,11082,11010,11011,11012,11073,10970,10972,12169,12136,11070,11040] 
set surface_color,  pcol24, surf_pocket24 
set_color pcol25 = [0.902,0.361,0.490]
select surf_pocket25, protein and id [4186,4188,4193,4196,4223,4225,5372,4254,4258,5404,5335,5370,5371,5366,5368,4227,4229,4231,4251,5406,5397,5428,4187,4195,4198,5334,5359,4197,4192,5361,4199,4191] 
set surface_color,  pcol25, surf_pocket25 
set_color pcol26 = [0.702,0.278,0.341]
select surf_pocket26, protein and id [7652,7654,7655,7619,8456,8455,8768,8459,8742,8744,8735,8736,8702,8691,8734,8731,8733,8504,8540,8538,8539] 
set surface_color,  pcol26, surf_pocket26 
set_color pcol27 = [0.902,0.361,0.392]
select surf_pocket27, protein and id [15445,15475,15483,14412,13961,14342,14378,14382,14372,15509,14446,14341,14343,14344,14345,14346,13962] 
set surface_color,  pcol27, surf_pocket27 
set_color pcol28 = [0.702,0.294,0.278]
select surf_pocket28, protein and id [14370,14371,14413,14334,14337,15227,15228,15232,15445,14414,15193,15190,15195,15413,15411,15446,15240,15238,14338,14343,15444,15261,14330,14333] 
set surface_color,  pcol28, surf_pocket28 
set_color pcol29 = [0.902,0.424,0.361]
select surf_pocket29, protein and id [6054,6053,6077,6125,6508,6088,6092,6440,6121,6470,6472,6474,6439,6476,6436,6438,6506,6471,3724,6480] 
set surface_color,  pcol29, surf_pocket29 
set_color pcol30 = [0.702,0.369,0.278]
select surf_pocket30, protein and id [10512,10513,10514,10515,12792,11447,12791,12793,10478,10480,10479,12817,12819,12790,12825,12826,12827,12860,10488,10489,10490,12818,11462] 
set surface_color,  pcol30, surf_pocket30 
set_color pcol31 = [0.902,0.522,0.361]
select surf_pocket31, protein and id [4190,5260,5263,5201,4164,4163,5332,5334,5328,5330] 
set surface_color,  pcol31, surf_pocket31 
set_color pcol32 = [0.702,0.443,0.278]
select surf_pocket32, protein and id [8351,8814,8317,8358,8354,8776,8785,7843] 
set surface_color,  pcol32, surf_pocket32 
set_color pcol33 = [0.902,0.620,0.361]
select surf_pocket33, protein and id [9776,9778,9765,9771,9772,9766,9529,9798,9801,7204,8947,8949,7205,9530,9531,8913,9569,8142,9770,9769,9745,7231,7232] 
set surface_color,  pcol33, surf_pocket33 
set_color pcol34 = [0.702,0.518,0.278]
select surf_pocket34, protein and id [11004,12139,12104,12107,12109,11105,11106,12141,12108,11003,11745,11779,12110] 
set surface_color,  pcol34, surf_pocket34 
set_color pcol35 = [0.902,0.718,0.361]
select surf_pocket35, protein and id [9922,7074,7076,7078,7080,9907,9906,10006,9912,7062,7040,7067,7065,7038,7039] 
set surface_color,  pcol35, surf_pocket35 
set_color pcol36 = [0.702,0.596,0.278]
select surf_pocket36, protein and id [13155,13187,13189,13150,13152,13156,13122,13200,12743,12766,12771,12778,12782,10426] 
set surface_color,  pcol36, surf_pocket36 
set_color pcol37 = [0.902,0.812,0.361]
select surf_pocket37, protein and id [9922,9924,7076,7078,7080,9072,9073,9883,9885,9046,7040,7043,7039,9117,9154,9126] 
set surface_color,  pcol37, surf_pocket37 
set_color pcol38 = [0.702,0.671,0.278]
select surf_pocket38, protein and id [5649,5678,6454,3686,3722,3688,6482,3691] 
set surface_color,  pcol38, surf_pocket38 
set_color pcol39 = [0.890,0.902,0.361]
select surf_pocket39, protein and id [11090,11132,11092,11708,11064,11103,11743,11744,11770,11771,11769,11741,11734,11736,11738,11739] 
set surface_color,  pcol39, surf_pocket39 
set_color pcol40 = [0.655,0.702,0.278]
select surf_pocket40, protein and id [9900,9913,9454,9455,9456,7140,9861,9483,9902] 
set surface_color,  pcol40, surf_pocket40 
   

deselect

orient
