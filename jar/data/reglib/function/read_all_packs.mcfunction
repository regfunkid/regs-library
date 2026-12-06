# Inform players of how many packs have been loaded, then do a roll call of all loaded packs so they announce themselves. 
# Sadly must be run in a seperate function so it can be scheduled AFTER all other packs are loaded, or at least make sure it's loaded at the end.

tellraw @a [{text:"[Reg's Library] ","color":"yellow"},{text:"Finished loading ",color:"white"},{score:{name:"world","objective":"reglib.loaded"},color:"white"},{text:" datapack(s)!",color:"white"}]
function #reglib:roll_call