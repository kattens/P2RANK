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

load "data/O96914", protein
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

load "data/O96914_points.pdb.gz", points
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
select surf_pocket1, protein and id [5284,5245,5248,5317,4645,5015,5018,5316,5319,6577,6580,6609,5285,5238,6392,6393,4980,5237,4627,6134,6404,6541,6407,6389,6396,5998,6120,6122,6129,5999,6128] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.329,0.278,0.702]
select surf_pocket2, protein and id [208,215,1979,2340,2343,628,631,632,634,1513,1068,640,1499,1062,1063,1498,1061,1503,1505,1508,1055,1656,1495,1684,1506,1057,1059,1186,629,203,205,338,364,386,387,389,755,780,772,773,764,765,768,630,1053,1054,1056,789,1977,2335,2348,1973,1975,2334,2336,2338] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.698,0.361,0.902]
select surf_pocket3, protein and id [240,243,244,246,664,661,1545,1559,1560,1100,1102,665,2015,2381,2384,2385,2370,1085,232,234,238,655,1533,1094,1095,1529,1535,1536,659,657,1096,1537,2002,1996,2009,2365,2368] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.702,0.278,0.639]
select surf_pocket4, protein and id [1347,707,708,847,1302,1300,1303,1345,672,673,827,972,973,1304,1343,1342,1346,1145,723] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.545]
select surf_pocket5, protein and id [2198,2201,1602,1603,1745,1746,1861,1874,1876,1577,1584,2213,2214,2215,1618,2238,1883,1884,1862] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.353,0.278]
select surf_pocket6, protein and id [2490,2509,2507,2508,108,109,2303,2310,2593,2577,2488,2321,2594] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.729,0.361]
select surf_pocket7, protein and id [1080,1164,1610,1152,1756] 
set surface_color,  pcol7, surf_pocket7 
   

deselect

orient
