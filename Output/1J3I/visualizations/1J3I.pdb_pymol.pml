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

load "data/1J3I.pdb", protein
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

load "data/1J3I.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [792,795,796,784,788,789,790,825,824,342,343,344,345,346,347,348,349,425,426,116,117,118,121,125,376,379,353,358,359,360,315,316,317,320,322,1277,1276,1285,1291,1279,1284,1527,1528,124,325,1520,1266,1268,1270,770,1308,1309,1289,1290,1298,462,115,110,464,892,893,862,863,831,833,864,832,472,461,471,463,465,466,866,868,822,823,826,827,840,432,434,433,397,385,865,894,916,899] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.361,0.702]
select surf_pocket2, protein and id [2198,2199,2274,2200,2707,2676,2678,2708,2709,2715,2670,2671,2185,2188,2193,2184,2679,2680,2675,2182,2183,3163,3168,3411,3412,3404,3169,1964,2156,2162,2189,2157,2160,2155,2668,2672,2673,2674,3173,3175,3174,2711,2752,2716,2750,2724,2305,2306,3154,3150,2657,2265,2300,2301,2302,2303,2304,1952,2266,1965,3192,3193,3160,3176,3182,1950,2654,3212,1957,1958,1961,1956,1959,2717,2777,2800,2747,2748,2749,2273,2311,2272] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.373,0.361,0.902]
select surf_pocket3, protein and id [8395,8371,8424,8458,8459,8211,8386,8388,8210,5329,8195,8380,5331,5332,8190,8200,5313,8399,8709,8402,8692,8710,7005,7006,7015,5321,5320,7281,8445,7480,7481,7482,7476,7478,7492,7517,8189,8191,7495,7518,8446,8448,8449,8450,8451,7307,7306,7308,7348,7349,8218,8220,7494,7713,8477,8478] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.380,0.278,0.702]
select surf_pocket4, protein and id [5728,5729,5641,5480,5693,5694,5481,5665,5962,5669,5672,5979,5980,5491,5488,5490,5758,4751,4578,4762,4764,4765,4788,4787,4748,4577,4618,4983,8043,8050,8061,8062,4268,4272,4274,4275,4276,4285,8051,5650,5658,8047,8060,5465,5459,5461,5460,5470,8033,8038,5718,5716,5720,5687,5689,5747,5715,4551,4750,5748,4585] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.600,0.361,0.902]
select surf_pocket5, protein and id [2426,2427,3121,1920,1921,3120,3745,3748,1891,3283,3739,2415,2416,2413,2414,2454,2455,2456,2457,3738,3719,3735,1895,3681,3682,1893,1894,2385,2386,2387,2384,3109,3111,3773] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.557,0.278,0.702]
select surf_pocket6, protein and id [8618,8621,8612,8619,8620,8314,8313,3921,4234,8290,8292,8271,8273,4235,8287,4334,4331,4335,8328,4330,7112,4328,4329,4220,8312,8286] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.831,0.361,0.902]
select surf_pocket7, protein and id [5889,5890,5598,5880,5883,5888,5541,5879,5882,5580,5579,5891,7059,7060,4382,4400,5582,6964,5557,5560,6963,6965,5543,5556,6949,5583,5584,7064,7061,7065] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.667]
select surf_pocket8, protein and id [8108,8111,8152,8150,5227,5184,8125,5185,5328,8197,5330,7593,8159,8160,8161,5234,5346,5258,5224,5259,5225,5327,8127] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.741]
select surf_pocket9, protein and id [1698,6165,6166,1697,4411,4405,5799,5801,5876,5877,5869,4413,4425,6153,6167,6164,6150,6147,4426,4427,4428,6149,1719] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.486]
select surf_pocket10, protein and id [5395,5397,7914,5420,5422,7957,5431,5430,8076,8057,7927,7954,7955,7964,7988,7989,7925,7928,7929,5381,8060,8058,5467] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.514]
select surf_pocket11, protein and id [4734,4514,4551,4542,4545,4752,4750,5688,5718,5716,5719,4517,5720,5721,5692,4736,4745,4746,4751,5691] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.310]
select surf_pocket12, protein and id [1398,54,55,616,617,1399,1797,1798,6478,578,6475,6462,6458,6460,6466] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.435,0.361]
select surf_pocket13, protein and id [7758,7761,7773,7774,7353,7762,7923,7361,7372,7374,7378,7874,7359,7854,7867,8969] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.427,0.278]
select surf_pocket14, protein and id [4629,4630,4631,4641,4642,5144,5146,5137,5124,5032,6239,5044,5193,5154,5135,5149,5150,5158,5043] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.667,0.361]
select surf_pocket15, protein and id [6335,6334,6338,4518,4501,4502,6359,218,6331,6309,4506,217,202] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.608,0.278]
select surf_pocket16, protein and id [7789,5059,5407,8137,5405,8120,7787,7788,8135,7793,5414,5053,5057,5058,5391,5390,5415] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.894,0.361]
select surf_pocket17, protein and id [8488,8489,7751,7710,7712,8231,8215,8216] 
set surface_color,  pcol17, surf_pocket17 
   

deselect

orient
