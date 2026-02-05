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

load "data/A0A7M4BHX9", protein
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

load "data/A0A7M4BHX9_points.pdb.gz", points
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
select surf_pocket1, protein and id [839,842,844,846,318,319,320,837,840,1004,820,823,826,830,1325,1334,1341,1326,1329,1338,1340,1348,1358,291,292,295,333,335,323,328,321,325,1578,1577,409,875,874,890,334,883,881,882,877,916,918,889,1320,408,1316,436,437,438,439,440,441,912,914,943,1317,91,93,1360,86,87,92,96,94,99,400,401,407,1496,434] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.416,0.278,0.702]
select surf_pocket2, protein and id [1872,1871,29,1446,1448,1449,2333,26,28,30,2269,2297,2301,1847,2307,2308,2309] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.878]
select surf_pocket3, protein and id [638,1235,655,2170,2172,2174,2171,2173,2169,1198,1199,1204,1207,1208,1209,2146,1201,2186,1237,654] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.380]
select surf_pocket4, protein and id [2331,2360,2321,2325,2295,2297,2299,2300,554,2298,562,2301,76,1286,2333,55,2320,2322] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.620,0.361]
select surf_pocket5, protein and id [1247,1129,699,1246,974,976,1251,721,718,745,724,725,744,746,781,709,1253,1250] 
set surface_color,  pcol5, surf_pocket5 
   

deselect

orient
