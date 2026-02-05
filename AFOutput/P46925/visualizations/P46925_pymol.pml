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

load "data/P46925", protein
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

load "data/P46925_points.pdb.gz", points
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
select surf_pocket1, protein and id [1980,1982,1301,1312,1314,1316,1318,1347,1348,1349,1613,1663,1342,1343,1344,1352,1612,2057,2042,1630,1631,1633,1664,1845,1122,1299,1285,1961,1962,1922,1924,1967,1972,1891,1884,1886,1887,1888,1890,1867,1367,1361] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.616,0.278,0.702]
select surf_pocket2, protein and id [3396,3347,3349,2714,2715,2711,2713,1310,2699,1306,2732,1088,1122,2723,2725,1299,1300,1290,1295,1982,1301,2700,2544,2538,2540,2543,1120,1285] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.361]
select surf_pocket3, protein and id [2266,2317,2318,2249,557,562,584,586,587,2331,2333,560,2288,2292,708,710,596,689,690,691,687,688,620,580,551,552,555,550,3613,3619,3626,3630,3629,3631,3632,613,2278,2264,2252] 
set surface_color,  pcol3, surf_pocket3 
   

deselect

orient
