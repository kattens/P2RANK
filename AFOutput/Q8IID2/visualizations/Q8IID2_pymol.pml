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

load "data/Q8IID2", protein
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

load "data/Q8IID2_points.pdb.gz", points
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
select surf_pocket1, protein and id [5681,5225,5683,5227,5287,5679,5682,5684,5254,1046,5693,5428,5680,5660,5234,5251,5252,5406,1099,1096,5407,1133,1132,1129,1130,1131,1146,1144,1147,5279,5429,5276,5280,5391,1045] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.365,0.702]
select surf_pocket2, protein and id [339,300,301,471,5826,5827,302,6182,289,290,327,6181,6142,340,5862,5864,5863,6109,5828,6150,6108,473,5855,329,5817,5805,5807,468,469,5818,5853,5819,5820,5821,5816,6220,266,486,5812] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.361,0.361,0.902]
select surf_pocket3, protein and id [15085,15086,15714,16093,16094,15704,15705,15712,16197,16201,16203,15270,15420,16196,16066,15665,15252,15088,15670,15687,15092,15143,15145,15146,15091,15094,15103,15132,15268,15269] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.365,0.278,0.702]
select surf_pocket4, protein and id [5711,5713,824,5700,5701,5703,6256,6257,6275,6249,6247,6273,5738,798,801,795,796,5715,5213,5752,5753,5705,5707,5709,5670,5675,5669,5671,5672,5673,5699,5704,5214,5218,6277,5210,5209,5211,6233,6235,826,6241,825,787] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.576,0.361,0.902]
select surf_pocket5, protein and id [14510,14353,14346,14326,14328,14330,14338,14334,14086,14371,14374,14084,14085,13610,14054,14078,13565,13566,14062,13581,13569,13571,13580,13582,13608,13636] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.533,0.278,0.702]
select surf_pocket6, protein and id [13665,15988,15949,15951,15953,15467,15979,15982,13646,15479,15482,15483,15485,13670,13673,13662,13978,13980,13981,13982,13983,17782,13647,13638,13667,13974,17758,13984,13986,17759,13645] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.792,0.361,0.902]
select surf_pocket7, protein and id [1100,5721,5717,1124,1135,5710,5712,1051,5722,1098,5748,5749,5759,5750,1059,1061,1063,1092,5800,5802,5790,5794,1125,1057,1087,1090] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.702]
select surf_pocket8, protein and id [15421,16201,16203,16204,15270,16205,16218,16219,16220,15383,16226,16228,15386,15119,15123,15132,15268,15269,15285,15284,15382,15388,15393,15395,15356] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.792]
select surf_pocket9, protein and id [14369,14370,14371,14372,14085,14092,14116,14118,14083,14088,14090,14091,14366,14368,14395,14398,14396,14307,14311,14310,14144,14323,14448,14467] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.533]
select surf_pocket10, protein and id [15469,15470,15455,15458,10222,10232,10237,13737,13666,13586,13587,13644,13589,13598,13600,10234,15433,15435,15434,10268] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.576]
select surf_pocket11, protein and id [590,591,593,594,617,759,760,624,735,734,138,140,141,619,620,623,114] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.365]
select surf_pocket12, protein and id [14386,14184,14185,14190,14203,14205,14300,14303,14770,14772,14773,14793,14183,14774,14777,14782,14768] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.361,0.361]
select surf_pocket13, protein and id [5766,605,5815,764,747] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.365,0.278]
select surf_pocket14, protein and id [15733,15770,3657,3659,3656,3658,3660,16572,15760,15762,16599,3662,16354,16615,16614,16649,16069,16365,16367,16573] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.576,0.361]
select surf_pocket15, protein and id [1124,1134,1136,5712,5210,5212,5209,5211,5707,5709,5677,5214,5218,1122,1132,5225,5223,5715,5213,5711,5713] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.533,0.278]
select surf_pocket16, protein and id [10290,10291,10292,10293,10294,10295,10266,14708,15590,14531,14530,15401] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.792,0.361]
select surf_pocket17, protein and id [15990,16254,15966,16258,16260,16261,16262,16268,15991,16006,16253,16255,16462,16454,16466,16467,15993,15963] 
set surface_color,  pcol17, surf_pocket17 
set_color pcol18 = [0.702,0.702,0.278]
select surf_pocket18, protein and id [10201,10234,10235,10236,15407,15408,15435,15398,15400,15412,15399,10267,10301,10303] 
set surface_color,  pcol18, surf_pocket18 
   

deselect

orient
