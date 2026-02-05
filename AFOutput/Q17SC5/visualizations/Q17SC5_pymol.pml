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

load "data/Q17SC5", protein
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

load "data/Q17SC5_points.pdb.gz", points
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
select surf_pocket1, protein and id [1301,1316,1312,2540,2543,3347,1343,1344,1845,1926,1967,1972,1888,1890,1891,1982,1350,1613,1886,1887,1880,1884,1630,1633,1663,1627,1628,1629,1631,1646,1889,1137,1285,1118,1120,1123,1121,1122,1086,1088,3396,3349,1962,1911,1913,1290,1299,1300,1308,2699,2705,2713,2714,1306,1309,1310,1311,2538,2700,1128,1133,2723,2724,2725,2732,2715,1975,1347,1348,1352,1612,2042] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.616,0.278,0.702]
select surf_pocket2, protein and id [2957,2959,3319,3320,1064,1067,1069,2895,1020,1057,1058,1059,1025,1026,1028,1029,1030,1032,2806,2814,2776,2813,2778,3322] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.361]
select surf_pocket3, protein and id [578,580,3625,3629,2288,2292,2278,2264,3612,575,2266,613,3628,3630,3631,2252,581,586,587] 
set surface_color,  pcol3, surf_pocket3 
   

deselect

orient
