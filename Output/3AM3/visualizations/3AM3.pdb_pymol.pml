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

load "data/3AM3.pdb", protein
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

load "data/3AM3.pdb_points.pdb.gz", points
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
select surf_pocket1, protein and id [2273,2289,2290,3896,3897,3898,3902,2272,2254,2262,2263,2266,2255,2269,2488,2489,2251,2252,2253,3120,3121,3123,3124,3125,3128,3126,3132,2300,3508,2293,2309,2302,3506,3863,3504,3505,3909,3912,3135,3905,3907,3908,3173,3906,3930,3932,3924,3523,3525,3526,3527,3957,3136,3649,3650,3521,3522,3524,3603,3601,3622,3624,3172,3174,3862,3512,3513,2741,2463,3138,3143,3144,3139,3145,2753,3309,3310,3130,2462,2464,2465,2466,2467,3131,2727,2743,2461,2731,2459,2460,3964,3869,3872,3875,3878,3966,3867,3992,3991] 
set surface_color,  pcol1, surf_pocket1 
set_color pcol2 = [0.278,0.298,0.702]
select surf_pocket2, protein and id [1691,1692,1698,1701,1702,1703,1697,107,1301,1303,1300,1308,1445,104,112,97,100,922,920,58,59,60,61,62,63,64,69,70,272,274,295,296,919,923,924,926,927,929,931,935,934,937,942,78,79,80,76,116,66,1418,1419,1444,969,938,944,930,567,571,551,555,262,271,266,267,269,565,268,270,1104,572,577,1316,1318,1664,1759,1396,1317,1320,1322,1752,1704,1707,1727,1725,1658,1667,1670,1673,1761,109] 
set surface_color,  pcol2, surf_pocket2 
set_color pcol3 = [0.533,0.361,0.902]
select surf_pocket3, protein and id [2128,2129,2131,1787,1789,2111,2132,2133,2108,2127,1320,1322,1657,1660,1328,1376,1366,1331,1333,1358,1359,1811,2181,2168,1779,1780,1809,1810,1812,1813,2152,2151,2159,2130] 
set surface_color,  pcol3, surf_pocket3 
set_color pcol4 = [0.565,0.278,0.702]
select surf_pocket4, protein and id [4355,4371,3536,3538,3992,3994,3984,4013,4014,4015,4016,4017,4018,4401,3985,4370,4372,4378,4379,4388,4389,4328,3865,3874,4349,4350,4351,4331,4347,4353,3571,3581,3563,3862,4311,3533,3580,3576,3588,3525,3527,3856] 
set surface_color,  pcol4, surf_pocket4 
set_color pcol5 = [0.902,0.361,0.878]
select surf_pocket5, protein and id [576,577,588,1108,655,1104,572,271,273,565,268,270,566,693,695,567,571,929,942] 
set surface_color,  pcol5, surf_pocket5 
set_color pcol6 = [0.702,0.278,0.533]
select surf_pocket6, protein and id [1909,1916,1914,1927,1912,1676,1899,1915,1921,122,153,89,84,155,427,428,1928,91] 
set surface_color,  pcol6, surf_pocket6 
set_color pcol7 = [0.902,0.361,0.490]
select surf_pocket7, protein and id [4103,2277,2315,2615,2317,2348,2609,2611,2612,4125,3881,4121,4126,4133,4114,4117,4120,4119] 
set surface_color,  pcol7, surf_pocket7 
set_color pcol8 = [0.702,0.329,0.278]
select surf_pocket8, protein and id [2466,3157,3158,2840,2742,2753,3312,3313,2763,2764,2897,2895] 
set surface_color,  pcol8, surf_pocket8 
set_color pcol9 = [0.902,0.620,0.361]
select surf_pocket9, protein and id [1544,1510,1517,1519,1541,1542,1153,1154,1577,1173,1175,1554,1150,1176,1179,1586] 
set surface_color,  pcol9, surf_pocket9 
set_color pcol10 = [0.702,0.631,0.278]
select surf_pocket10, protein and id [3724,3759,3791,3746,3782,3355,3384,3385,3381,3358,3715,3749] 
set surface_color,  pcol10, surf_pocket10 
   

deselect

orient
