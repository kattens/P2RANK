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

load "data/Q25882", protein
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

load "data/Q25882_points.pdb.gz", points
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
select surf_pocket1, protein and id [673,734,788,789,702,737,735,775,787,783,785,3430,929,276,304,306,917,918,919,305,302,745,674,1346,951,952,950,940,941,942,943,944,955,958,962,3410,932,936,355,798,329,661,792,353,662,1329,663,664,665,666,672,791,704,705,706,1089,301,303,307,644,1326,1328,975] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.278,0.702]
select surf_pocket2, protein and id [5068,5069,5071,4625,4627,5077,5087,5274,4503,5079,5081,4626,5105,5102,4622,4500,4504,4506,4474,4497,4211,4210,4213,4603,4587,4592,4597,4600,4598,4599,4521,4529,4496] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.576,0.361,0.902]
select surf_pocket3, protein and id [1180,1187,128,129,763,765,974,977,127,1195,1196,1197,1199,998,750,92,93,1211,1213,1198,1164] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.616,0.278,0.702]
select surf_pocket4, protein and id [4045,3746,3788,3750,3748,3755,4412,3962,3975,4442,4465,4428,4441,3822,4421,4434] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.792]
select surf_pocket5, protein and id [4221,4226,4274,4268,4293,4230,4233,4238,4267,4617,5630,4295,4310,4615,4618,5622,5635,5637,5639,5640,5105,5111,5108,5120,4239,5113,5114,5116,5642] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.447]
select surf_pocket6, protein and id [5676,5681,5682,5683,5679,5684,5702,5704,5596,5706,5667,5616,5670,5673,5675,4916,5557,5561,5742,5586,5588,4915,5919,5920,5595] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.361]
select surf_pocket7, protein and id [1548,3434,3436,3437,3439,3069,210,228,237,1547,1557,3185,3178,3174,3190,3203,3197] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.447,0.278]
select surf_pocket8, protein and id [913,915,1592,324,898,3159,3162,1598,317,346] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.792,0.361]
select surf_pocket9, protein and id [3059,3060,3088,3325,3085,3086,3087,2994,3004,2982,3003,2725] 
set surface_color,  pcol9, surf_pocket9 
   

deselect

orient
