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

load "data/Q8IDK6", protein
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

load "data/Q8IDK6_points.pdb.gz", points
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
select surf_pocket1, protein and id [12052,11739,11744,11736,12054,12046,12049,13773,12047,12048,11752,11754,11756,13010,13013,13018,13015,11457,11456,11458,11460,13756,13914,13916,13917,13918,14042,14043,14044,10623,10625,10630,11432,10628,10637,13909,13911,10652,13910,11459,10639,10641,14045,14046,11903,13892,13908,11885,11886,13893,13894,13895] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.369,0.702]
select surf_pocket2, protein and id [4160,4468,4157,4159,4162,4305,4306,4307,4310,4308,4465,4467,4482,4480,4503,4101,3954,3956,4163,4116,4118,4539,4540,4518,4520,4521,4522,4523,4169,4170,4208,4245,4055,4205,4230,4171,4173,4174,4452,4294,4318,4144,4153,4242,4246] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.361,0.373,0.902]
select surf_pocket3, protein and id [13301,13810,13811,13172,13326,13322,11728,11729,11730,11884,11885,11886,11727,11777,11725,13339,13340,13343,13373,13346,13348,13374,13786,11724,11726,11776,13321,11697,11870,11706,13492,13332,13789,13795,13887,13888,13891,13885] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.349,0.278,0.702]
select surf_pocket4, protein and id [11875,11589,11590,11781,11787,11894,13294,11803,11566,11567,11653,11677,11678,11674,11639,11786,11788,11691,11693,11514,11516,11549,11769,11770,11912,11570,11563,11572] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.553,0.361,0.902]
select surf_pocket5, protein and id [10652,13041,13043,13044,13045,13046,13047,13049,13910,14037,10650,10651,10653,10654,10655,10641,10648,10663,13912,13918,13008,13013,13018,13011,13015,12975,13000,13007,13001,13002,12973] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.510,0.278,0.702]
select surf_pocket6, protein and id [10577,10592,14381,14384,10601,10610,10613,10614,10616,14070,14071,14059,14044,10582,10583,10585,10586,12058,12061,12072,12075,12060,12047,12044,12048,14376,12076,14371] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.757,0.361,0.902]
select surf_pocket7, protein and id [8912,8882,8909,8943,14874,14842,14844,14846,8911,8874,13527,13541,13542,13544,8917,8884,8886,13543,14847,14848] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.671,0.278,0.702]
select surf_pocket8, protein and id [165,164,166,167,169,391,393,385,387,389,390,392,348,350,382,384,358,359,352,363,354] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.839]
select surf_pocket9, protein and id [11365,11367,11374,11343,14129,10635,10636,14418] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.573]
select surf_pocket10, protein and id [10867,10907,11410,11412,11416,11444,11411,11165,11174,11136,11417,10869] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.361,0.631]
select surf_pocket11, protein and id [153,155,354,357,165,163,166,167,169,319,349,351,352,307,192,162,189,197,202,200,198,231,305] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.278,0.412]
select surf_pocket12, protein and id [14351,14471,14476,14486,14478,14480,14481,14483,14224,14438,14225,14651,14354,14099,14490,14491,14508,14634,14631,14633,14630] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.361,0.427]
select surf_pocket13, protein and id [14445,14416,14418,11003,14121,14128,11004,11000,14130,14446,11345,11346,14126] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.306,0.278]
select surf_pocket14, protein and id [11717,11718,11737,11733,11734,11735,11715,12050,12051,12055,12068,13773,12052,11739,12033,11736,12054,12065,12057,12062,13756,11728,11729,11731,13895,13785,13786,11723,13795,13787] 
set surface_color,  pcol14, surf_pocket14 
set_color pcol15 = [0.902,0.498,0.361]
select surf_pocket15, protein and id [14064,14081,12066,12067,12075,14336,13777,14083,14290,13771,13364,13404] 
set surface_color,  pcol15, surf_pocket15 
set_color pcol16 = [0.702,0.467,0.278]
select surf_pocket16, protein and id [11142,11143,11145,11144,11146,11148,10786,10789,11183,2099,10879,10845,10811] 
set surface_color,  pcol16, surf_pocket16 
set_color pcol17 = [0.902,0.702,0.361]
select surf_pocket17, protein and id [5359,5361,5362,5363,5365,5517,5514,5528,5673,10745,10746,5516,5680,10719,10691,10744,5527] 
set surface_color,  pcol17, surf_pocket17 
set_color pcol18 = [0.702,0.624,0.278]
select surf_pocket18, protein and id [14931,14933,14943,14944,9268,14940,14942,14929,14927,8936,9266] 
set surface_color,  pcol18, surf_pocket18 
set_color pcol19 = [0.894,0.902,0.361]
select surf_pocket19, protein and id [10966,10968,10964,10932,10930,10605,11414,11415,11405] 
set surface_color,  pcol19, surf_pocket19 
   

deselect

orient
