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

load "data/O77385", protein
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

load "data/O77385_points.pdb.gz", points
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
select surf_pocket1, protein and id [10462,11812,11813,11814,11815,11817,10485,10488,10489,10865,10866,12280,10750,10751,10452,10722,11802,12267,12274,12263,10498,10461,10495,10497,11810,10423,10425,10427,10723,10731,10733,10736,10729,12244,11816,11829] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.302,0.278,0.702]
select surf_pocket2, protein and id [7494,7474,7475,7496,8367,8368,8370,8372,8371,7276,7279,7425,7441,7262,7265,7445,7476,7480,10294,10298,8387,8389,8395,8397,8398,8359,11193,11196,11197,11205,11330,11332,11198,12680,11206,10288,7848,7850,7847,7849,7858,8333,8334,8335,8358,8357,8331,8332,8343,11347,11348,11331,10293,7801,7803,8361,8363,8364,8366,8391,7800,7806,12719,12721,12692,12681,12715] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.631,0.361,0.902]
select surf_pocket3, protein and id [7336,7343,7344,7385,7517,11367,11369,7515,7516,11158,11181,11363,11365,10326,11360,11362,10284,11180,7714,7325,7326,7331,7384,7332,7334,7382,10299,10303,10307,7328,7500,10323,10328,10318,10319,10352,10305,10306,7338] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.678,0.278,0.702]
select surf_pocket4, protein and id [7376,7021,7378,7394,7395,7396,7023,7192,7319,7392,7044,7169,7167,7168,7045,7124,7316,7313,7125,7203,7204,7373,7579,7543,7580,7521,7523,7062] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.682]
select surf_pocket5, protein and id [10685,10687,10554,10724,10689,11927,11926,10613,11916,10612,11924,11892,11914,10597] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.341]
select surf_pocket6, protein and id [11032,11033,12760,12756,12757,12770,11000,11025,11026,11028,11062,11064,7796,7799,12758] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.522,0.361]
select surf_pocket7, protein and id [10514,10741,10510,10511,10513,10519,10710,10544,10546,10746,10748,10487,10488,10772,10775,10783,10785,10712,10714] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.596,0.278]
select surf_pocket8, protein and id [11049,11053,12508,12512,11677,11679,12510,11048,11050,11056,11057,11061,11024,11082,12515,11678,11680,11682,12520] 
set surface_color,  pcol8, surf_pocket8 
   

deselect

orient
