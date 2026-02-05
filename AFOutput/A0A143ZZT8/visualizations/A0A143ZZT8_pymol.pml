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

load "data/A0A143ZZT8", protein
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

load "data/A0A143ZZT8_points.pdb.gz", points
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
select surf_pocket1, protein and id [1984,1995,2324,2438,2440,2441,2442,3332,754,774,777,778,1826,1828,2269,2270,2274,2275,2259,2260,766,769,2948,2962,2874,2877,3312,3331,3314,2886,2931,1821,1822,1829,2444,2448,2879,755,758,745,733,735,739,740,741,743,2949,2950,2252,1979,2882,2467] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [2002,2439,2451,2453,2456,2861,2001,2299,524,466,525,2018,2019,3346,3347,3348,3350,2017,2414,2430,2433,2434,2222,2223,2186,2188,2191,2195,2477,2862,2485,2834,1155,1122,1140,1141,1156,2460] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [1191,1194,1197,2125,2087,2064,2089,1170,1172,1178,1179,3353,3354,503,3375,3367,3369,3368,3377,3352,2148,2153,2074,2076,2122,2146,2147,2124,2126,2152,2160,2189,1181,1166,1173,1174,1176,1192,1183,1185,1188,1161,2822,3376,2805,3520] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [568,647,1979,2323,583,680,1978,564,646,711] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [96,122,159,2376,2360,2385,123,124,288,157,88,119,93,2406,132,300,262,264,325,285,297,284] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [2460,2466,1807,1808,1809,1810,1811,1813,1122,1141,467,1117,539,451,2453,2455] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [2530,2535,3807,3759,3787,3797,3802,2496,2837,2826,2828,2499,2502,2504,3760,3547,2491,2528,3784,3786] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [568,564,416,64,2424] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [3788,3790,1340,1342,3967,3970,1338,1339,1341,1344,3792,3794,3968,3796,3932,3935,3938] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [3595,3594,3533,3701,3869,3699,3822,3848,3849,3846] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
