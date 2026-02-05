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

load "data/P13922", protein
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

load "data/P13922_points.pdb.gz", points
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
select surf_pocket1, protein and id [5041,5042,5043,3367,4599,5048,3369,3196,3160,3368,3370,3405,3406,4078,2893,2896,2881,2885,2886,2891,2892,3378,3379,3383,3601,3603,3194,3234,3236,3195,3381,4311,4312,4258,4332,4334,4336,4346,4347,4335,4366,3169,4283,4286,4290,4580,4306,4597,4578,4579,4097,4099,4109,4107,4108,4376,4378,4270,4276,4563,4565,4564,4310,3136,3132,3133,4339,4338,4337] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [1349,878,1352,915,906,904,909,913,316,317,322,348,353,350,345,905,907,320,1390,1357,850,864,871,872,1036,853,856,1380,1039,1609,1610,342,343,344,867,869,870,1364,1358,1359,1361,1370,1372,1373,430,432,433,431,470,459,461,462,463,464,465,466,1000,975,914,922,948,950,944,946,111,112,124,125,425,121,426,434,360,359,358,115,116,117,119] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [1489,1490,1488,98,101,1507,1510,1319,510,484,489,488,1336,487,512] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [2673,2694,1741,1742,1744,453,1859,1507,1510,455,489,1857,1837,1836,1731,2696] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [3143,4927,4929,4930,4928,4910,3080,3125,4955,3130,3140,209,211,213,212,3119,4974,4977,3148,3149,3151,215,3178,4952] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [4418,4419,4494,4488,4495,4487,4450,3024,4415,4442,4764,4766,4772,4785,4788] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [898,885,889,1115,1117,900,1070,1071,1103,958,928,930,1133] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
