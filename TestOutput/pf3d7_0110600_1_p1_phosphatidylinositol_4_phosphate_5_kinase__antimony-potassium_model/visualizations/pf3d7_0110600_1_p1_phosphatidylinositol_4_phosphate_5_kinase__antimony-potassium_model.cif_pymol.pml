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

load "data/pf3d7_0110600_1_p1_phosphatidylinositol_4_phosphate_5_kinase__antimony-potassium_model.cif", protein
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

load "data/pf3d7_0110600_1_p1_phosphatidylinositol_4_phosphate_5_kinase__antimony-potassium_model.cif_points.pdb.gz", points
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
select surf_pocket1, protein and id [2797,2798,2799,10352,10358,10366,10367,10368,10364,10363,10387,10388,2921,2922,2924,2918,2947,2923,2949,10365,2812,2786,2840,2792,10351,10353,10355,10357,10720,2813,10259,10260,10298,10299,10300,10301,10302,10303,10324,2956,2959,2946,2984,2985,2986,10594,10562,10616,10617,10585,10586,10587,818,819,852,2950,2978,3012,2766,2767,2768,2763,2764] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.369,0.702]
select surf_pocket2, protein and id [11508,11510,11491,12432,12434,11490,11470,11369,11353,11355,12336,12406,12338,7887,11471,7886,12039,12040,12407,12430,12451,12453,12067,12069,12041,12100,12076,12075,12077] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.361,0.373,0.902]
select surf_pocket3, protein and id [12414,12416,11420,11423,11445,11447,11114,11116,12346,12347,12348,12343,12344,12345,11115,11463,11408,330,332,11076,11062,11063,11064,451,462,463,442,449,11415,11068,11078,11113,11079,12421,12423] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.349,0.278,0.702]
select surf_pocket4, protein and id [12492,10818,10819,11995,12487,12010,12011,10817,13651,12012,13649,13659,12503,12512,13142,12488,13678,13673,13676,13653,13654,13655,13656,13669,13670,13671,13685,12058,12059,13672,10783,10787,11939] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.553,0.361,0.902]
select surf_pocket5, protein and id [2885,2887,2888,2902,2904,10701,10702,10703,2900,11959,11952,11954,11728,11731,2886,11686,2911,11720,11721,11687,11689,11685] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.510,0.278,0.702]
select surf_pocket6, protein and id [10170,10172,6337,6358,6360,6361,10140,10141,10146,10134,10135,10136,6355,6336,6332,9427,9429,9430,9465,10137,10139,9412,10169,10171,10173,9396,9399,9401,9406,10168,9403,9408] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.757,0.361,0.902]
select surf_pocket7, protein and id [12674,12675,12677,12800,12661,12668,10834,12638,12637,12639,13109,13108,13894,13950,12648,13892,13895,13896,10842,10846,10847,10848,10837,10841,10838] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.671,0.278,0.702]
select surf_pocket8, protein and id [11888,11889,10846,10847,10848,11899,10812,10832,13672,12058,12059,10815,12012,10810,10813,13658,13659,13660,10800,10834,11918,12011,13654,13685] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.839]
select surf_pocket9, protein and id [12760,12761,12572,12574,12575,12578,12762,13186,13215,12763,13216,3264,3288,3265,3253,3259,3263,12588,12589,12856,12561,3227,3256,3254,12790,12585,12586,12729,12730] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.573]
select surf_pocket10, protein and id [802,804,845,2941,843,811,812,11759,11809,11795,2964,2967,2933,2935,2936,2939,2932,815,2930,11816,2908,2965,2966,2968,2969,3001,3002,3003,11838,785,793,11808] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.631]
select surf_pocket11, protein and id [12531,11968,11970,12500,12493,12496,12530,12506,12508,13493,13521,13488,13489,13491,13492,12269,12271,11612,13463,12532,11609,13443,11627,11629,12292,11971,11972,11973] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.412]
select surf_pocket12, protein and id [11198,11200,11201,6212,11202,6250,6210,6218,6224,6247,6245,6246,6248,6244,11219,11222,11223,11221,2485,2472,2479,2480,2486,6209,6213,6214,6208,2463,11382,11402,11377] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.361,0.427]
select surf_pocket13, protein and id [2911,2930,11816,2910,11952,11953,11760,11814,11759,2931,11839,10763,10765,2969,10742,10735,11835] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.306,0.278]
select surf_pocket14, protein and id [2448,2507,2506,11720,11721,2869,2870,2879,2880,2847,2873,2874,2886,2883,11718,11719,2494,11687,11689] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.498,0.361]
select surf_pocket15, protein and id [10985,10987,10989,10992,10993,10996,262,10979,11092,10974,11021,11027,11029,11073,11074,11022,11082,299,300,258,261,289,291,260] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.467,0.278]
select surf_pocket16, protein and id [10137,10138,10139,7352,7351,7331,9429,9430,9464,9465,10134,10135,10136,9401,9402,9403,10163,9482,9484,9460] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.702,0.361]
select surf_pocket17, protein and id [10678,10695,2813,10258,10260,10720,2811,2895,2894,2893,10639,10642,10641] 
set surface_color,  pcol17, surf_pocket17 
set_color pcol18 = [0.702,0.624,0.278]
select surf_pocket18, protein and id [13770,13902,13901,13769,13740,13741,10847,13109,13108,13894,13895,13896] 
set surface_color,  pcol18, surf_pocket18 
set_color pcol19 = [0.894,0.902,0.361]
select surf_pocket19, protein and id [12314,11214,11584,11210,11212,11205,11206,11498,11499,11520] 
set surface_color,  pcol19, surf_pocket19 
   

deselect

orient
