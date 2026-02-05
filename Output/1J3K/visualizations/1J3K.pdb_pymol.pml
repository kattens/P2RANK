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

load "data/1J3K.pdb", protein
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

load "data/1J3K.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [1276,1273,775,796,797,800,801,802,803,778,793,795,832,461,462,112,115,425,117,118,121,464,110,466,1315,1316,319,320,1305,1282,1283,1286,1292,1296,1297,1298,1299,1291,794,116,119,961,358,359,360,345,342,343,344,347,348,349,353,316,317,1534,1535,322,426,124,125,379,463,838,839,840,870,871,872,434,433,873,874,875,876,846,847,830,430,869,465,899,900,923,906,473,474] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.349,0.702]
select surf_pocket2, protein and id [2628,2657,2658,2618,3108,2181,2182,2183,2623,2627,3109,2621,2622,2619,2620,2196,2197,2153,2154,2198,2163,2186,2187,2184,2264,1962,1963,2217,2664,2665,2666,2656,2660,2672,2673,2696,2697,2698,2699,2701,2271,2272,3361,3112,3116,3118,3360,3122,3124,2157,2158,2155,2180,2302,3102,3141,3142,2629,3099,2300,2263,1950,1953,1948,1955,1956,1959,3278,1954,1957,2601,3131,2301,2303,2304,2726,2749,2695,2298,2299,2268,2309,2310] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.404,0.361,0.902]
select surf_pocket3, protein and id [5591,5430,5615,5912,5619,5929,5930,5622,5440,4933,4712,4714,4715,4698,4738,5697,5707,5678,5679,5698,5665,5637,5643,5644,5639,4568,4527,4528,4702,4700,4701,5431,5600,7993,5415,7994,7995,7996,5410,4224,4225,4226,5409,5411,4737,7967,7977,7985,5608,7984,4218,4222,4235,7976,7956,7972,7975,4501,5666,5667,5668,5669,5670] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.416,0.278,0.702]
select surf_pocket4, protein and id [8322,5280,5281,8626,8644,5270,5271,6936,6938,6939,6940,5282,8358,8329,8333,8643,8336,6949,8144,8145,8305,8392,5279,8129,8140,8314,5258,5263,6932,8155,7241,7242,8154,8393,7415,7416,8134,7426,7428,7429,7647,8123,8125,8379,8380,8382,7414,7412,8124,7451,7452,8384,8385] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.663,0.361,0.902]
select surf_pocket5, protein and id [4280,4184,8224,4185,8552,8553,8554,8555,8207,4281,8205,8221,4284,4285,8262,7046,8546,8246,8247,8248,8220,8243] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.616,0.278,0.702]
select surf_pocket6, protein and id [5839,5841,5840,4350,5832,5838,5548,6994,5510,6898,6899,5507,5533,5506,5529,5530,6883,5532,5534,4332,6998,6999,6995,5491,5493] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.878]
select surf_pocket7, protein and id [1232,1234,591,584,592,583,6412,80,621,622,6436,6438,1243,6399,6401,6402,6405,6437,552,553,554,6403] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.584]
select surf_pocket8, protein and id [5278,8130,8045,8086,8084,8131,8094,8061,8059,5177,5134,5135,8095,5280,5184,5147,5277,5296,5145,5174,5207,5208,5209,8082,8083,7527] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.620]
select surf_pocket9, protein and id [3675,3682,3688,3695,3698,2422,2391,3689,2429,2430,2460,2420,2387,2388,3058,3069,3070,1918,3060] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.380]
select surf_pocket10, protein and id [5826,5778,5749,5751,5781,5827,5775,5807,5819,4363,4355,4361,6122,6100,6103,6117,6121,4375,4376,6114,6116,6097,1704,1705,6099,1721,1722,1728,1723,1730] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.361]
select surf_pocket11, protein and id [7891,5345,5347,5348,5372,7848,5370,5380,5331,7898,8010,7859,7861,7862,7991,7992,7888,7922,5416,5417,7994] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.380,0.278]
select surf_pocket12, protein and id [5104,5107,4982,4580,4581,4591,4592,4978,4579,5143,6189,5087,5099,5094,5096,5074,4993,4994,5108] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.620,0.361]
select surf_pocket13, protein and id [7293,7295,7801,7813,7814,8903,7692,7708,7707,7857,7287,7696,7306,7808] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.584,0.278]
select surf_pocket14, protein and id [4501,5666,5667,5668,5669,5670,5671,4464,4492,4495,4467,5638,4702,4700,4701,4684,4686,4695,4696] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.878,0.361]
select surf_pocket15, protein and id [6285,215,225,209,210,211,214,6259,6281,250,251,6284,6309,6288,4451,230,202] 
set surface_color,  pcol15, surf_pocket15 
   

deselect

orient
