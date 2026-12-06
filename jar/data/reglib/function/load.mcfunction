# When the world is loaded, the "world" gets its reglib.loaded score set to 1. This is how any projects using the library can detect that it's properlly loaded--if you pack uses Reg's Library, make sure it uses this score to check that it's on or something could break!
# It also sets the reglib.version score to whatever the current version is. "v1.0.0" is written as "100" for example.
# If admins or server operators want to uninstall Reg's Library, just manually reset the score by using the following command (simply removing the pack from your world won't get rid of the score!!):
# "/function reglib:uninstall"

scoreboard players set world reglib.loaded 0
scoreboard objectives add reglib.version dummy
scoreboard players set world reglib.version 100

# The following commands below check if other packs that use Reg's Library have "pinged" to say they detect the pack is enabled.
# TLDR: If Reglib is loaded, count how many packs are loaded and say so. If Reglib not loaded, all packs using it will whine about it

# How it works is:
# Each pack that uses Reg's Library adds a reglib.loaded scoreboard.
# Then, those packs each use a function to increase the "reglib.loaded" score of "world" (a fake player representing the world loaded) by 1. If 3 packs are enabled that each use Reg's Library, the reglib.loaded score would be "3" (one for each pack loaded).
# If ANY pack loads and does NOT detect that the reglib.loaded score has been changed since being created, an advancement triggers which fires off a dialog screen for every player connected and informs them that Reg's Library is NOT installed. This advancement check is done in each pack loaded under a special "reglib" namespace, since obviously this pack can't do it if it isn't installed at all (since all packs will use the same "reglib" namespace, this shouldn't cause any overlap problems)
# If all datapacks detect that the reglib.loaded score has been edited (and thus, Reg's Library is installed), they won't launch their "check for error" schedule. If they do somehow, Reg's Library clears the schedule just in case
# Since every pack that uses Reg's Library may do so in a different way, it may not be *required* that the pack is installed, but for safety reasons, it's better to ensure players know they need it enabled (and on the right version!)
# If everything is loaded correctly, Reg's Library will remove the schedule for the error checking, and everything will be hunky dory :)

execute if score world reglib.loaded matches 0.. run schedule clear reglib:check_for_error
execute if score world reglib.loaded matches 0.. run schedule function reglib:read_all_packs 5s
execute if score world reglib.loaded matches 0.. run schedule function #reglib:all_good 3s replace