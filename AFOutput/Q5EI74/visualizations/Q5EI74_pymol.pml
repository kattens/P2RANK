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

load "data/Q5EI74", protein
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

load "data/Q5EI74_points.pdb.gz", points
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
select surf_pocket1, protein and id [3842,7058,3846,3841,3893,3894,7021,7023,3799,3844,3848,3849,3877,3880,7060,4363,4778,4325,4326,4339,4807,4323,4327,4321,4346,3819,3812,3813,4742,4324,4366,4796,4798,7382,5141,5148,5149,5151,5186,5157,5159,5162,4773,4774,5140,5142,5471,5474,5542,5569,5571,5573,5575,5576,5533,5543,5545,7025,5521,7022,7035,6940,7034,5177,5180] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.353,0.702]
select surf_pocket2, protein and id [2083,2085,2086,6862,2111,2112,2113,3534,3533,3535,3536,2145,2222,3557,2257,2220,2227,2221,2144,2191,2231,2136,3507,3504,3501,3502,3529,3531,3532,3498,3499,3527,3558,6823,6793,6794,6795,6796,6798,5424,5425,5426,5427,5419,2074,3475,530,531,532,521,2261,2258,2253,2255,2256,2259,2048,2084,491,492,493,2232,3474,3500,5411,6859,6955,6869] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.388,0.361,0.902]
select surf_pocket3, protein and id [3376,3388,3389,3390,3392,6736,3362,3383,5701,5674,5676,5677,5678,5679,5681,5710,6702,5712,6732,6735,6664,6698,6700,6751,3409,3410,3413,3415,5303,3351,5306,5309,5310,3346,3347,3349,5334,5331,5333,5304,5308] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.396,0.278,0.702]
select surf_pocket4, protein and id [3828,3827,3857,3705,3776,3773,3756,3758,3757,3707,3732,3702,3710,3703,4137,4172,4174,3866,3821,3823,3825,3826,3853,3868,3709,4108,4111,4135,4136,4139,4145,4138,4103,3712,3856,4112] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.631,0.361,0.902]
select surf_pocket5, protein and id [5243,7638,5268,5269,3284,7637,5693,5696,5697,5692,5694,5698,5727,5728,3259,5632,5221,5223,5225,5224,5261,5667,5656,7675,5703,5244,5245,7365,7641,7642,7671,7673,7640,7666] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.584,0.278,0.702]
select surf_pocket6, protein and id [2150,2142,2147,2149,2153,2189,2208,2210,2194,2200,2203,283,281,341,343,345,241,244,382,325,392,386,381,385,423,420,422,383] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.875,0.361,0.902]
select surf_pocket7, protein and id [233,234,236,240,384,410,411,413,227,310,229,266,228,408,378,2764,2767,412,414,416,208,2723,2759,2761,2762,2763,2765,326,237,309,324] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.627]
select surf_pocket8, protein and id [7105,7356,7358,5619,5620,7102,7136,7126,7133,6672,6673,7740,5660,5661,7125,7331,7337,7679,7715,7741] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.682]
select surf_pocket9, protein and id [6815,7118,7146,6813,6814,7120,3544,6853,6855,3540,3579,3584,3586,6785,6787,3516,7296,7270,3592,7295,7297,7298] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.439]
select surf_pocket10, protein and id [5697,7703,5720,6627,6628,6629,5719,6632,6634,6635,7704,6671,6643,7740,6641,6603,7730,7732,7700,7702,7738,7727,7728] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.439]
select surf_pocket11, protein and id [2512,2515,2549,2303,2277,2280,2548,159,2521,2523,161,153,124,125,2316] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.310,0.278]
select surf_pocket12, protein and id [4012,3688,4048,4114,3931,3932,3902,3906,4113,4085,4435] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.522,0.361]
select surf_pocket13, protein and id [2082,489,2087,2088,2090,486,2041,2043,2045,2050,529,547,501,548,2056,2058] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.502,0.278]
select surf_pocket14, protein and id [6742,6743,6709,3452,3453,6716,6777,6778,6779,7147,7166,6756,6771,6774,6776,6786,6787,3483,7146] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.765,0.361]
select surf_pocket15, protein and id [3433,3435,5414,5413,3436,1845,1847,5376,5382,5371,5395,5396,5400,3408,3410,3412,5374,5370,3426,3420,3422] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.690,0.278]
select surf_pocket16, protein and id [2289,2290,2291,2387,2388,2389,2391,2510,2512,2515,2279,2485,2486,2402,2247,2249] 
set surface_color,  pcol16, surf_pocket16 
   

deselect

orient
