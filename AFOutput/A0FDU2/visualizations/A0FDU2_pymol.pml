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

load "data/A0FDU2", protein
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

load "data/A0FDU2_points.pdb.gz", points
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
select surf_pocket1, protein and id [3850,3844,3846,3848,4328,4341,4775,4776,4325,5578,3851,5577,7023,7057,7060,3845,3847,3895,3815,4348,5547,5142,5143,5462,5575,5151,5523,5535,6940,7034,7035,7022,7025,7020,7019,7021,3896,3801,7017,3821,3814,5545,5497,5519,5505,5495,5476,5161,5164,4329,4777,4780,4326,5473,5499,5179,5188,7382,4365,4368,4798,4800,4809,4772,4773,4781,4705] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.349,0.702]
select surf_pocket2, protein and id [2088,2273,2115,187,2241,186,2267,2271,2240,2268,2280,2282,2114,2146,455,215,216,2211,482,508,510,519,153,152,481,2234] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.404,0.361,0.902]
select surf_pocket3, protein and id [2446,2448,2727,2765,2723,2725,2732,2250,2312,2318,2290,2292,2444,2385,2388,2390,2393,2434,2363,2367,2368,2356,2362,2389,2391,2403,2289,2291,2726,2724,2286,2288,2692,2695,2698,2700,2701,2735,2737,2304,2306] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.416,0.278,0.702]
select surf_pocket4, protein and id [2278,2282,2293,2730,2731,2281,2512,2514,2517,183,2523,2524,2525,2519,2242,186,2551,159,161,155,160,2291,2728,2677,2678,2679,2680,2279,2292,2487,2488,2483] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.663,0.361,0.902]
select surf_pocket5, protein and id [4174,3868,3870,3714,3704,3709,3712,3827,3828,3829,3830,4176,4105,4140,3778,3858,3707,3705,3859,3775,3758,3760,3734,4147,4137,4138,4139,4141,4170] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.616,0.278,0.702]
select surf_pocket6, protein and id [7099,7102,7131,7133,7137,7159,7157,5619,5621,5622,7329,7331,7333,7354,7358,7105,7337,5662,5661,5691,5649,5651,5654,7715,7739,7740,7741,7679] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.878]
select surf_pocket7, protein and id [3232,3235,3236,7271,3237,3243,7269,3271,3272,6813,6814,6787,6815,7116,7118,7119,7120,7295,7307,7298,7267,7270,3581,3580,6851,6853,7148,7153,7236,7143,7146,7175,7235,7237] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.584]
select surf_pocket8, protein and id [6671,6672,6673,6708,6670,6635,6631,6628,6603,6604,6633,6643,6641,5647,5684,5650,5652,5654,5689,5714,5703,5678,5680,5706,5674,5675,5676,6605,5709,5712,6702,6699] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.620]
select surf_pocket9, protein and id [3910,4437,3908,4115,4087,4050,4085,4088,3909,3934,3933,3717,3690,3944,4420,4422] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.380]
select surf_pocket10, protein and id [530,532,531,2085,2087,2078,2079,2081,2082,2043,2273,2113,2115,2272,2274,520,2047,2045,2075,1839,2104,2106,2260] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.361]
select surf_pocket11, protein and id [7365,7640,5698,7642,7671,7673,7675,5262,5225,5226,5227,7666,5245,5246,5247,5665,5669,5668,5695,5658,5705,5263,5271,5729,5634] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.380,0.278]
select surf_pocket12, protein and id [5375,6622,6624,6662,5338,5340,5344,5376,6656,6659,6660,6661,6664,6698,6751,6696,5335,5337,6632,6634,6635] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.620,0.361]
select surf_pocket13, protein and id [3415,3417,3206,3201,3219,3216,3247,3252,3218,3220,3438,3386,3262,3383,3385,3263] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.584,0.278]
select surf_pocket14, protein and id [545,117,496,497,498,73,111,114,115,76,141,144,82,72,500,474,75,592,120,116,502,503,505,509,471,178] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.878,0.361]
select surf_pocket15, protein and id [4193,4523,4525,4481,4498,4478,4158,4524,4156,4166] 
set surface_color,  pcol15, surf_pocket15 
   

deselect

orient
