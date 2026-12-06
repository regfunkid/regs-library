# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/2.0.0/) (though does not follow it wholly),
and this project *loosely* adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
The main difference is that the MAJOR.MINOR.PATCH system doesn't change the MAJOR indicator, as most version changes are NOT backwards compatible and the MINOR indicator will increase regardless of if that version can be played in an earlier update.
However, if the version update is a bug fix/patch/update that does NOT change the resourcepack or datapack format, and does NOT otherwise add anything notable, then the PATCH indicator will be updated accordingly.
TL;DR: This pretty much follows Mojang's update structure for Minecraft updates. If "Version 1.4.2" is confusing for you to read, read it instead as "Version 4.2" and see how that feels for you.

Update numbers are written in YYYY/MM/DD format.

## [1.0.0] - 2026-12-04

### Added
#### Misc
- Added a system for giving custom items
  - The system is modular, so it's easy to add new `give_item` entries to your own datapack and access them using Reg's Library
  - Please refer to the info documents in the datapack's files for more... well, info.
- Added an example `give_item` command
- Added a `give_item` command for spawning an Admin Bow (item id is `reglib:admin_bow`)
- Added a `give_item` command for spawning an Admin Mining Tool (item id is `reglib:admin_tool`)
- Added various Item, Block, Entity Type, Mob Effect, and Worldgen tags for use in datapacks. They reflect Forge's tag system and also share the `dp` namespace (for common datapack tags)
  - This means that if a player wanted to reference any chest block in an `/execute` command, they could do so with the `#dp:chests` tag, and likewise with an item tag
  - The namespace is not named `c` like forge (for common tags) because it would likely cause conflicts with the tags if those forge tags were loaded at the same time. At least this way, players will be able to choose between either Forge `c` tags or Reg's Library `dp` tags