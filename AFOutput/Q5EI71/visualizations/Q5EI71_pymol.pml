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

load "data/Q5EI71", protein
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

load "data/Q5EI71_points.pdb.gz", points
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
select surf_pocket1, protein and id [3895,3896,3801,3821,3814,3850,3851,4809,3844,3846,3848,4327,4328,4341,4348,4329,4773,4775,4776,4780,4744,3815,4326,4323,5570,5534,5572,5574,5576,7018,7050,7051,7053,5143,5543,5546,5142,5187,5149,5150,5158,5160,5163,4803,5178,5577,4798,4800,7375,3879,3882,4365,4368,7364,5522,7027,7028] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.369,0.702]
select surf_pocket2, protein and id [5222,5224,5225,5226,5261,5668,5262,5694,5667,5699,5700,5702,7358,7634,7664,7668,7635,5697,5698,3286,3261,5728,3285,3304,5270,5244,5245,5246,7629,7631,7628,7630,7633,7656,7659,5633,5657] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.361,0.373,0.902]
select surf_pocket3, protein and id [3858,3704,3705,3868,3709,3714,3870,4176,3712,4138,3828,3829,3830,3859,3825,3827,4174,4139,3734,3707,3775,3778,3758] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.349,0.278,0.702]
select surf_pocket4, protein and id [5334,3372,3392,3393,3361,3394,5305,5309,3396,3398,6732,5678,5680,5682,6750,6730,3371,3367,3390,3362,3373,6729,6731,5335,5336,5337,5339,5308,5332,5371,5343,5374,5375,5344,6740,3415,3417,3391] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.553,0.361,0.902]
select surf_pocket5, protein and id [6852,6854,7113,3516,3518,6812,6813,6814,7264,3517,7260,7262,7263,7290,7291,7288,7110,7136,7139,7168,7107,7111,7300,3541,3542,3544,3547,3548,3546,3581,3590] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.510,0.278,0.702]
select surf_pocket6, protein and id [2085,2087,2115,2274,2260,2263,2272,530,532,520,521,2104,2106,2081,2043,3536,3537,3538,3502,2045,2047] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.757,0.361,0.902]
select surf_pocket7, protein and id [2216,2218,224,2485,2488,2489,2460,2490,223,2463,2465,2497,2498,2491,253,2457,160,2527,2529,2531,2558,158,188,189,191,195,197,2242,183,2525,2524] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.671,0.278,0.702]
select surf_pocket8, protein and id [3463,6711,6715,3451,3454,6742,6714,6741,6773,6776,6777,6778,3485,3482,6785,6786,7140,7159,6717,7168,7156,3517,6708] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.839]
select surf_pocket9, protein and id [2249,2250,2251,2404,2402,2393,2388,2390,2442,2443,2444,2445,2448,2487,2488,2489,2483,2512,2481,2478,2292,2293,2242,2281,2525,2514,2523] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.573]
select surf_pocket10, protein and id [455,481,2114,216,2113,2115,2234] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.631]
select surf_pocket11, protein and id [2139,2233,2235,3557,2192,2193,2194,3559,3568,2229,2223,2087,2115,2234,2260,2255,2257,2258,2259,3535,3537,3538,3560] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.412]
select surf_pocket12, protein and id [5618,5621,7351,7098,7672,5661,7700,7129,7330,7708,7322,7324,7119,7734,6672,7092,7095,7118,7124] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.361,0.427]
select surf_pocket13, protein and id [3908,3717,3690,4115,3910,4437,3934,4087,4088,4085,3909] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.306,0.278]
select surf_pocket14, protein and id [2382,2389,2391,2393,2515,2388,2390,2698,2724,2726,2728,2730,2386,2380,2700,2443,2445,2509,2513,2479,2731,2729,2478,2767,2727,2481] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.498,0.361]
select surf_pocket15, protein and id [5720,5757,7659,7660,6594,6595,6592,5727,5728,5729,5698,6631,6633,7693,7695,6627,7657,6593,7725] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.467,0.278]
select surf_pocket16, protein and id [2216,224,2487,2488,2489,2490,2491,2217,2249,2242,2281,2525,2292,2293] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.702,0.361]
select surf_pocket17, protein and id [3489,3491,3495,3496,3498,3501,2287,2369,2316,3522,3524,3525,3526,3527,3560,2365,2368,2342,2343,2248,2285,2286,2290,2253,2259,2256,2250,2403,2404,3490,3468,2344] 
set surface_color,  pcol17, surf_pocket17 
set_color pcol18 = [0.702,0.624,0.278]
select surf_pocket18, protein and id [72,76,145,73,71,75,505,509,178,115,111,114,144,545,562,502,471,497,474,503,506,498,496] 
set surface_color,  pcol18, surf_pocket18 
set_color pcol19 = [0.894,0.902,0.361]
select surf_pocket19, protein and id [408,410,411,413,414,416,412,384,382,380,324,326,240,242,310,234,266,227,233,270] 
set surface_color,  pcol19, surf_pocket19 
   

deselect

orient
