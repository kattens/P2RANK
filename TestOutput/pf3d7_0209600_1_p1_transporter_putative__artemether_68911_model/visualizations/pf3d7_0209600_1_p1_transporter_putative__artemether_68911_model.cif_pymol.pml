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

load "data/pf3d7_0209600_1_p1_transporter_putative__artemether_68911_model.cif", protein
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

load "data/pf3d7_0209600_1_p1_transporter_putative__artemether_68911_model.cif_points.pdb.gz", points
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
select surf_pocket1, protein and id [7215,7217,3849,3851,3852,3853,3854,3883,3813,3812,3814,6522,6511,6514,6515,6516,6502,4453,4484,4454,4474,4485,6545,7182,6534,6535,7250,7251,7254,7220,7257,4417,7207,7209,7210,7249,8592,7259,7260,4413,4414,4441,4442,7177,7213,8647,8631,8648,7180,6523,5051,5053,3782,3787,3821,5990,5992,5994,5968,5969,5970,3790,3802,3803,3808,3809,3810,3811,3815,3848,8565,5937,5902,5940,6751,3770,3778,3805,6721,6753,5989,5991,7311,7288,7289,7290,4415,4416,8561,8575,8573,8563] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.388,0.702]
select surf_pocket2, protein and id [6247,6250,6251,3944,3977,3979,3999,4000,4001,6011,6212,6213,6246,4002,4016,3829,6004,6245,6273,6279,3966,3968,3970,3936,3943,6302,6316,6317,3945,5786,3828] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.361,0.420,0.902]
select surf_pocket3, protein and id [7330,7665,7666,8895,8897,4303,7360,8885,8886,8883,4296,8882,8922,8547,7695,7352,8526,8557,8545,7693,8555,7382,7632,7634,7381,7424,7426,7425,7427,7388,7390,4285,4281,4276,4277,4278,4263,7423] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.294,0.278,0.702]
select surf_pocket4, protein and id [8609,8612,8611,8613,8786,8790,8792,8755,8784,8781,8782,8785,8823,8819,8820,8821,8822,8824,8549,8826,8825,8827,8860,8862,8547,8598,8601,8602,7267,7265,7232,8690,8655,7233,8689,8548,8582] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.455,0.361,0.902]
select surf_pocket5, protein and id [1060,1062,6896,6871,6872,6874,6905,6895,6893,6900,6902,1082,6897,6898,1070,1071,6102,3612,3620,3621,3622,3623,3624,6103,6951,6952,4160,4174,9045,9027,9029,3613,3590,3591,1044,1030,1064,1066,1068,6843,6985,6986,6865,6984,6863,6867,6868,6862] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.416,0.278,0.702]
select surf_pocket6, protein and id [4368,4342,8877,8846,6858,6889,7044,8902,7066,4340,6881,4314,4316,4318,6916,6917,6915,8976,9015,6914,6934,6933,6935,6936,6937,6887,4315,4317,8913,8915,8938,8939,8969,8967,8907,8906,8942,4311,4313,8970,8973] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.612,0.361,0.902]
select surf_pocket7, protein and id [2573,2595,2596,2597,680,2598,2599,2570,2571,2561,2560,617,618,624,625,654,628,619,621,623,2606,2609,2611,557,691,3467,3469,2565,2572,2574,9164,9168,515,517,9187,2536,2538,593,595,596,9167,9159,9160,9161,9162,9163] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.537,0.278,0.702]
select surf_pocket8, protein and id [3713,3715,3717,3718,6232,6233,6235,6198,6201,6231,6222,6179,3712,3693,3689,3691,3716,3677,3678,3679,3680,6168,6170,6172,3726,5545,3746,5566,5571,6236,6234,6267,5622,5570,5564,5565,5573,5596,5595,5597] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.765,0.361,0.902]
select surf_pocket9, protein and id [6158,6161,6194,8376,8377,8414,8382,8400,8417,8420,8416,8395,8378,8392,8388,4079,4080,4050,8422,4009,4048,4056,8449,4023,6160,6193,6195,4012,4014] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.655,0.278,0.702]
select surf_pocket10, protein and id [7804,5919,5917,7772,7776,8510,5922,5916,5926,5923,8507,8532,5896,5897,8531,7720,8566,7705,7714,7706,5931,7809,7810,7812,7814,7815,3986,5924,7811,7813,8511,8485,3987,4024,4026] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.878]
select surf_pocket11, protein and id [7102,7130,7128,8748,8775,8776,8777,8778,4375,4376,7066,7067,4366,4368,4367,4395,4396,4397,4398,4399,4400,4401] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.624]
select surf_pocket12, protein and id [8374,3442,3443,3445,9138,9139,3444,8354,8355,3680,6148,6145,9178,9179,596,9159,9161,9163,627,628] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.361,0.722]
select surf_pocket13, protein and id [2496,2498,2539,9153,354,356,2473,2509,351,420,2476,2474,2475,9165,9169,9171,448,450,449,8348,383,386,388] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.278,0.502]
select surf_pocket14, protein and id [8470,8471,8472,8474,7619,7620,7875,8476,7874,7873,7847,7833,7834,7842,7843,7870,7871,7872,8442,8484,7876,8441,8213,8443,8198,8201,8211,7835,8503] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.361,0.569]
select surf_pocket15, protein and id [7177,7189,8682,8683,8647,7191,5049,6523,5010,5012,5051,5053,7192,8670,8707,8674,5059,7215,7217,6515] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.278,0.380]
select surf_pocket16, protein and id [326,2497,2499,2500,2524,2526,2528,2494,2493,9141,9144,9147,2566,3467,2565,292,324,325,3500] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.361,0.412]
select surf_pocket17, protein and id [8735,8732,8733,8734,8736,8748,8775,8777,8772,7127,7129,8747,8742,8744,8745,8746,7153,8720,8721] 
set surface_color,  pcol17, surf_pocket17 
set_color pcol18 = [0.702,0.302,0.278]
select surf_pocket18, protein and id [6439,6448,6472,3904,5778,3900,3869,3899,5769,5771,3901,5800,5801,3902] 
set surface_color,  pcol18, surf_pocket18 
set_color pcol19 = [0.902,0.463,0.361]
select surf_pocket19, protein and id [5751,5753,5655,5657,5687,5688,5656,6312,6313,6314,6315,6316,6317] 
set surface_color,  pcol19, surf_pocket19 
set_color pcol20 = [0.702,0.420,0.278]
select surf_pocket20, protein and id [6607,6608,6609,4603,4615,4618,4619,4623,4629,4937,4938,6399,6400,4921,6408,4627,4671,6616,6618,6620] 
set surface_color,  pcol20, surf_pocket20 
set_color pcol21 = [0.902,0.620,0.361]
select surf_pocket21, protein and id [4354,7277,7271,7300,4353,4373,4351,8814] 
set surface_color,  pcol21, surf_pocket21 
set_color pcol22 = [0.702,0.541,0.278]
select surf_pocket22, protein and id [5534,5537,5538,5513,6793,5559,5561,5535,5536,5448,5446,6767] 
set surface_color,  pcol22, surf_pocket22 
set_color pcol23 = [0.902,0.776,0.361]
select surf_pocket23, protein and id [3773,3797,6266,3794,3770,3805,6753,3790,3803] 
set surface_color,  pcol23, surf_pocket23 
set_color pcol24 = [0.702,0.663,0.278]
select surf_pocket24, protein and id [5718,6360,6390,6385,6431,6435,6438,5717,5734,5739,5740,5737,5766,5767,5769] 
set surface_color,  pcol24, surf_pocket24 
set_color pcol25 = [0.871,0.902,0.361]
select surf_pocket25, protein and id [6889,7037,7007,6888,6943,6936,6967,7011,6968,7012] 
set surface_color,  pcol25, surf_pocket25 
   

deselect

orient
