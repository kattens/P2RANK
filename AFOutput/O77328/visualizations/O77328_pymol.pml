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

load "data/O77328", protein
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

load "data/O77328_points.pdb.gz", points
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
select surf_pocket1, protein and id [11622,11489,11492,11491,12018,11444,11446,11452,11453,12431,11448,12088,11879,12024,12037,12457,12055,12056,12058,12061,12063,12458,11434,11436,11440,11441,11435,11437,11439,12041,11606,12637,12442,12640,12642,12644,12436,12638,12635] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.365,0.278,0.702]
select surf_pocket2, protein and id [9824,9825,9827,9836,12571,12574,12562,12572,12247,12249,9799,9800,12281,9838,9822,9786,9788,9793,12544,11854,11863,12253,12257,12277,11844,11847,11848,11851] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.792,0.361,0.902]
select surf_pocket3, protein and id [10816,10817,10818,10820,10822,10823,11972,11971,10815,10819,10778,10779,10813,11962,11965,10768,10785,11630,11481,11483,11484,11485,11640,11643,11475,11478,11629] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.533]
select surf_pocket4, protein and id [9864,12520,12521,12511,12606,9863,12027,12622,12623,12476,12473,12475,12494,12509,11849,11851,11853] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.361]
select surf_pocket5, protein and id [1816,1853,1850,1851,1852,1817,1869,1926,1927,1725,1726,1777,1940,1941,1820,2586,2579,2582,2575,2573] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.533,0.278]
select surf_pocket6, protein and id [12324,12325,12328,12939,12946,12720,12722,12723,12969,12947,13450,13471,13468,13466,12725] 
set surface_color,  pcol6, surf_pocket6 
   

deselect

orient
