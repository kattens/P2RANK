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

load "data/O96134", protein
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

load "data/O96134_points.pdb.gz", points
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
select surf_pocket1, protein and id [18572,18094,18474,18498,18123,18077,18079,18086,18576,18089,18085,15570,15571,15572,15574,15566,15568,15569,15892,15575,15578,15586,15863,15869,17629,18578,18579,17611,17612,18064,17610,18050,18062,18067,17627,17788,17624,18568,18573,18574,17822,17893,17894,18043,18045,18571,18073,18071,18070,18072,18076] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [20096,20093,20067,20068,20069,20070,20071,20103,19774,19776,19778,19819,20058,20056,19775,19777,20175,20157,20158,20172,20174,20139,20097,19803,19814,19816,19815,19804,19817,19818,19854,19806,19855,19766,20173,20159,20160,20161,20162,20163,20192,19805,19808,19844] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [17969,17971,17973,18024,17970,17977,15896,15898,15900,15803,15899,15778,15908,15801,17972,17974,17976,17952,17951,15782,15784,15786,15919,17949,15765,15761,15758,15760,15913,17619,17637] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [17636,18006,18009,17977,15898,15900,15902,15903,15803,15899,15901,15778,17991,18007,15445,17976,15446,15779,15414,15480,15482,15483,15484,15485,15481,17652,15882,15885,17633] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [19293,19294,19296,19292,19478,19266,1235,1228,1230,1234,19268,19269,19475,19441,19470,19479,19484,19486,19487,19485] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [8426,8427,8404,8406,8428,8430,8409] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [15825,15835,15562,15884,15885,15890,15821,15524,15526,15527,15528,15529,15530,15532,15813,15815,15817,15483,15474,15510,15513,15903,15901,15802] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [18853,18856,18854,18855,18862,18859,18861,18356,19427,18353,18365,18366,19421,19414,19416,19418,19420,18863,18865,19378,19402] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [17867,17582,18054,18511,18513,18530,18521,17870,18555,18556,18542,17901,18049,18059] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
