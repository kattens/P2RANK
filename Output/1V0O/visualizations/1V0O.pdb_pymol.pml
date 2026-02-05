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

load "data/1V0O.pdb", protein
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

load "data/1V0O.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [1070,65,122,617,962,967,239,235,236,238,84,72,74,76,77,83,71,121,123,323,353,561,564,565,566,237,562,1075,1077,87,934,951,975,1076,1078,969,950,964,965,1085,1071,1072,425,989,990,991,605,615,616,604,1067,222,586,69,589,597,570,1100,1221,1232,92,98,100,102] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [3179,3192,3288,3289,3292,3295,2642,2643,3284,3287,2356,2778,2310,2304,2309,2316,2317,2300,2302,2452,2354,2355,2787,2794,2297,2303,2299,2469,2782,2783,2465,2779,2781,2821,2828,3206,3207,2806,2809,2814,2803,2298,2833,2834] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [322,1091,1077,87,1078,239,238,84,1100,98,100,102,1168,94,96,106] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [2365,2367,2474,2757,2247,2249,2459,2246,2756,2713,2694,2695,2275,2276,2274,2363] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [1348,1367,1349,1310,1355,1356,1359,1340,1309,923,924,1184,1185,1187,1394,1189,1114,2905,2906,1113,904,1339,1334] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [3959,3960,3992,3994,3571,3943,3952,4311,4312,3570,4303,4302,3517,3553] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [1353,1354,1777,1726,2095,2079,2087,1743,1741,1735,1765,1768,1742] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [479,539,540,227,229,42,130,132,16,9,10,13,43,478,519,521,244,246,495] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [3140,3141,3402,3404,3406,3611,3526,3527,3121,3587,3401,3331,3332,3608,3610,3551,3555,3556,3566,3557] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [2119,2125,2128,1377,1408,1378,2131,2135,855,867,2140,1379] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
