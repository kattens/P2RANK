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

load "data/Q5EI72", protein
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

load "data/Q5EI72_points.pdb.gz", points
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
select surf_pocket1, protein and id [3819,3821,3844,3846,3847,3848,3851,3895,3814,3815,3850,4809,4773,4775,4776,4323,4325,4326,4327,4328,4329,4341,4348,7056,5570,5572,5574,4803,5187,5577,5148,5149,5576,7059,4798,4800,4744,4777,4780,5160,5163,5141,5142,5143,7381,3882,4365,4368,5534,5522,5543,5544,5546,7034,7033,3896,7016,3801,7018,7019,7020,7021,7024,7022] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.365,0.702]
select surf_pocket2, protein and id [6794,6796,6797,5412,530,2023,523,526,528,548,518,3455,2048,2042,2044,2021,2046,5426,5428,5433,5434,5420,5422,1821,1820,2022,6861,2043,532,3538,6791,6792,6795,3509,6822,2077,2075,3477,3506,3474,3476,3498,3500,3502,520,3497,3503,3504] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.361,0.361,0.902]
select surf_pocket3, protein and id [2281,184,187,222,224,186,2525,2488,2290,2249,2250,2291,2292,2293,2402,2404,2462,2464,2390,2442,2444,2489,2440,2523,2387,2388] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.365,0.278,0.702]
select surf_pocket4, protein and id [7645,5659,7619,7623,5657,5697,7685,5698,5694,7349,7346,7687,7688,7356,7611,7336,7341,7350,5226,5633,5664,5668,5669,7686,7721,5262,5269,5270,5728,5693,5699,7625,7626,7406,7407] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.576,0.361,0.902]
select surf_pocket5, protein and id [5396,5401,6752,3431,3433,3435,3437,6696,6698,6701,3434,3436,3438,3432,3411,3412,5372,6753,6762,6765,6731,6768,5343,5375,6699,5374,6659,6661,6663,6689,5371,6622,6623,6745,6747,6740,6732,6744,6750,6695,6660,6692,6693,6694] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.533,0.278,0.702]
select surf_pocket6, protein and id [3712,3734,3705,3704,3714,3709,3868,3870,4170,4174,4139,4138,3707,3778,3859,3829,3830,3758,3759,3775,3776,3827,3828,4176] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.792,0.361,0.902]
select surf_pocket7, protein and id [7429,7440,4872,7461,7465,7543,7438,7457,7639,7640,7641,7430,7375,7674,7676,7349,7346,4850] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.702]
select surf_pocket8, protein and id [5374,6657,6661,6663,5334,6621,6623,6750,5680,6631,6633,6658,6660] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.792]
select surf_pocket9, protein and id [3908,3909,4437,4420,3933,3934,3717,4087,3944,4422,4088,3691,4115,4014] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.533]
select surf_pocket10, protein and id [7294,7297,7268,7269,7270,3586,3590,3543,3548,3550,3581,7118,7119,7117,7113,7152,7174,3594,7147,6812,6814,6852,6854,6813,3542,3541,3518,3516,3517,3515,7142,7145] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.576]
select surf_pocket11, protein and id [2341,2183,2225,2226,2227,2368,252,283,2201,2204,251,253,2370,2371,2366,2397,2399,2401,2373,2216,2218,2465,2466,2251] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.365]
select surf_pocket12, protein and id [7098,7104,7356,7101,5620,7611,7129,7130,7132,5621,5648,7135,5661,7608,7610,7336,5659,5618,7124,7123,7125,7156,7158,7599,7612] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.361,0.361]
select surf_pocket13, protein and id [5460,5407,1860,5421,5423,1982,1984,1986,5501,5507,1979,1865,1874,1872,1854,1859,1845,5403,5430,5432,5408,5431,2015] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.365,0.278]
select surf_pocket14, protein and id [4864,4884,7668,7714,7671,7699,7712,7713,7739,7740,7701,7674,7676,7678,4844,4847,7469,7706,7702,7703,4870,7506,4866,4868,7467,4871] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.576,0.361]
select surf_pocket15, protein and id [5470,5472,5494,5496,5498,5499,5504,5475,5522,5544,5546,5461,5462,5143] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.533,0.278]
select surf_pocket16, protein and id [6952,6954,6955,2015,2013,2038,6953,6945,6946,2014,5429,6868,2047] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.792,0.361]
select surf_pocket17, protein and id [5343,5374,6659,6661,6689,6620,6622,6623] 
set surface_color,  pcol17, surf_pocket17 
set_color pcol18 = [0.702,0.702,0.278]
select surf_pocket18, protein and id [326,2202,2203,322,2147,2191,323,344,2144,2173,244,325] 
set surface_color,  pcol18, surf_pocket18 
   

deselect

orient
