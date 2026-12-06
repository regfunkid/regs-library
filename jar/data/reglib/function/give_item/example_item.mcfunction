# An example for the give_item system. Gives the player a diamond named "Free Diamond" with the lore "...because you're awesome".
# To add your own item entry to your datapack's give_item folder, copy this file, then replace the example data here. Don't touch the text with "$" on it.
# $give $(player) (example /give command data) $(count)

# This is the actual command that runs when this function is activated.

$give $(player) minecraft:diamond[minecraft:item_name="Free Diamond",minecraft:lore=[{text:"...because you're awesome",color:gray,italic:false}]] $(count)