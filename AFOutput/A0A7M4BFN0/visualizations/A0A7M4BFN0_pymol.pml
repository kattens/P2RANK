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

load "data/A0A7M4BFN0", protein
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

load "data/A0A7M4BFN0_points.pdb.gz", points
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
select surf_pocket1, protein and id [1329,1332,1333,1365,1367,852,853,1323,1324,294,439,923,925,1342,1336,319,320,321,322,882,323,325,328,317,318,1341,1584,1585,1576,1577,1578,881,897,844,847,846,839,842,828,831,849,851,888,890,1327,826,889,950,1345,1348,1355,825,1011,845,1347,291,292,297,335,355,333,334,401,405,408,409,400,91,92,94,96,100,295,99,438,975,445,447,448,437,440,441,436,86,87,89,434,406,1503] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.616,0.278,0.702]
select surf_pocket2, protein and id [2260,2272,2275,2276,2279,597,2304,2308,6,1,26,28,29,30,1453,27,1455,1456,2340,1878,1879,1854,2314,2315,2316] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.902,0.361,0.361]
select surf_pocket3, protein and id [567,2332,2305,2328,527,556,55,1293,1294,2338,2340,1285,553,555] 
set surface_color,  pcol3, surf_pocket3 
   

deselect

orient
