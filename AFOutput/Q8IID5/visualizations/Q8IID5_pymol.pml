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

load "data/Q8IID5", protein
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

load "data/Q8IID5_points.pdb.gz", points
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
select surf_pocket1, protein and id [11048,10951,10950,11045,11049,10531,10137,10139,9974,10140,9971,10544,10548,10030,9976,10028,10031,9970,9972,9977,10574,10389,10391,10525,10526,10155,10156,10154,11050,11051,11053,11055,11056] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.341,0.702]
select surf_pocket2, protein and id [12950,12980,12970,12971,12973,10089,9787,10426,10427,12982,9807,9911,10446,12947,12949,12272,10073,10133,10071,10072,9924,10444,9909,9908] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.424,0.361,0.902]
select surf_pocket3, protein and id [12371,12780,12783,12335,12334,12818,12276,10365,12299,12301,11032,11033,10399,10400,12277,10535,12253] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.435,0.278,0.702]
select surf_pocket4, protein and id [10725,10760,10761,11016,12379,12380,12381,12339,10759,10724,10726,11989,11990,11991,11992,11994,12368,12410,12377,12404,12408,12378,10751,10749,10753,11987,12418,12420,12421,11984,11982,12371] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.698,0.361,0.902]
select surf_pocket5, protein and id [4621,4974,4975,4976,4977,4978,4972,4595,4597,4579,4598,4937,4942,4943,4947,4584,4588,4625,4627,4623,4624,4626,4629] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.651,0.278,0.702]
select surf_pocket6, protein and id [10212,10008,10010,10011,11056,11070,11071,11073,11078,11079,11072,11080,10155,10156,10283,10213,10244,10247,10251,10255,10894,11057] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.824]
select surf_pocket7, protein and id [12744,9747,9751,9727,9728,9731,9773,9741,9744,9746,12740,10330,10332,10327,10350,12770,12724,12798,12796,12771,12787] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.278,0.533]
select surf_pocket8, protein and id [10892,10893,10894,11057,10911,11197,9999,2586,11056,11073,11078,11079,10010] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.361,0.545]
select surf_pocket9, protein and id [12740,10330,10332,10334,10327,10846,12744,9751,10346,10845,12755,12480,12752,12753,12770,12478,12768,10812,12467,12474] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.278,0.318]
select surf_pocket10, protein and id [9937,9939,10164,10024,10040,9934,9936,9893,9896,9858,9859,9860,9861,9864,9856] 
set surface_color,  pcol10, surf_pocket10 
set_color pcol11 = [0.902,0.451,0.361]
select surf_pocket11, protein and id [12280,12842,12845,12882,12884,12888,12889,12895,12850,12291,12290,12308,12901,12903,12928,12927] 
set surface_color,  pcol11, surf_pocket11 
set_color pcol12 = [0.702,0.459,0.278]
select surf_pocket12, protein and id [11922,11932,12002,8653,8654,11963,11961,11970,11971,11979,12000,11995,11998,11978,11999,11914,11919,11920,11925,11926,8652,8651,12443,8677,8678,8679] 
set surface_color,  pcol12, surf_pocket12 
set_color pcol13 = [0.902,0.729,0.361]
select surf_pocket13, protein and id [12502,12503,8829,12685,12686,8822,12687,8833,8823,8863,9662,9663,12730,12746,12732,8865,9677] 
set surface_color,  pcol13, surf_pocket13 
set_color pcol14 = [0.702,0.675,0.278]
select surf_pocket14, protein and id [12437,12457,12460,12405,12407,12402,10360,10783] 
set surface_color,  pcol14, surf_pocket14 
   

deselect

orient
