# Foothold Config Manager 2.8.9

**2.8.9**

- Fixed files-only updates showing **Unknown** or requesting custom review when a previous update saved the same SAM formations in a different order.

**2.8.8**

- Fixed **Update existing missions** being unavailable before a scan or when the scan found no compatible missions.
- Added the option to select a verified original marked **Already updated** and create another copy under a different name. **Select all** skips these originals.

**2.8.7**

- Fixed warehouse stock shifting to the wrong unit when a files-only update removes ships from a mission saved with an unnumbered warehouse list.
- Fixed files-only updates failing to add a new script to a mission saved by DCSServerBot MizEdit.

**2.8.6**

- Fixed NEW badges disappearing when switching instances. Each updated Config keeps its unread badges until you review them or close the Manager.
- Changed the Red and Blue buttons in Difficulty advanced to match the larger buttons in AI Flights.
- Fixed completed missions staying selected and disabling warehouse options for the next update.
- Fixed files-only updates asking for custom review when only aircraft failure settings or other unrelated editor settings differ.
- Fixed files-only updates rejecting missions saved by DCSServerBot MizEdit.
- Changed files-only scans to use DCSServerBot originals by default in each folder that has them. Folders without originals use active missions. Clear **Scan ORIG files only** to scan active missions everywhere.
- Fixed access to the mission list when a scan finds only incompatible files or an empty DCSServerBot folder.
- Changed remote Config publishing to stop creating extra backups.

**2.8.5**

- Changed Open, Save and Browse to use Windows dialogs again so you can use pinned folders and shortcuts.
- Fixed files-only updates getting blocked when a release moves a ship group or removes unused ships.
- Changed files-only updates to remove stock attached to retired units while keeping other local stock by default.

**2.8.4**

- Added **Use warehouses from the new mission** to files-only updates. Leave it unchecked to keep your stock and dynamic spawn assignments.
- Fixed large batches of mission updates running out of preparation memory.

**2.8.3**

- Added a review step for custom missions, including added or removed aircraft and extra Lua scripts.
- Changed files-only updates to apply compatible ground formations, waypoint changes and zone removals from the new release.
- Changed files-only updates to replace bundled Foothold gameplay scripts, including edited copies, while keeping extra scripts, pictures and audio.
- Fixed updates getting blocked when only the embedded Config’s release stamps were missing and its settings still matched the original.
- Replaced the Windows file and folder pickers with dialogs that follow the Manager theme and zoom level.

**2.8.2**

- Added guidance for finding MissionScripting.lua in the DCS installation and a picker for detected client and dedicated server installations.
- Fixed the outer window border to match the Manager theme on Windows 11.

**2.8.1**

- Fixed mission downloads selecting a cached Config instead of your instance’s Config.
- Added a review step to create a missing Normal or WW2 Config from the downloaded mission in your DCS Missions folder.
- Changed dialog buttons, lists, checkboxes and confirmation prompts to follow the selected theme and zoom level.
- Fixed clipped labels and buttons when adding or renaming an instance, managing presets and restoring defaults.
- Fixed overlapping dropdowns when choosing defaults for both Normal and WW2.
- Fixed an error when closing the column width and removed row menus.
- Fixed the window extending off screen when moved to a smaller display.
- Fixed clipped buttons in Copy to instances and Comments when display scaling changes.
- Fixed the alignment of custom weapon fields with their Add buttons.

**2.8.0**

- Added a review option to keep compatible player and AI aircraft customizations during verified mission updates.
- Fixed updates blocked by a newly added `AllowJHMCS` setting on otherwise unchanged aircraft.
- Added a searchable aircraft list and custom IDs for CAP, Red CAS and Blue CAS, including empty WW2 lists.
- Changed Difficulty advanced tables to use a consistent layout with Add and Remove below the grid.
- Changed grids to use larger text and checkboxes. Click anywhere in an editable checkbox cell to toggle it.

**2.7.9**

- Fixed mission updates that skipped the verified merge when a script-only update was also available.
- Changed verified updates to keep your entire warehouse, including stock, fuel, ownership and spawning settings.
- Fixed detection of installed missions that have no script reinstall option.
- Fixed updates for missions carrying a valid receipt from an older desktop update.
- Added matching weapon names and aliases across the desktop and web Managers, including TALDs, HARM and Fox 3.
- Added highlighting and navigation for matching weapons already on the right-hand list.

**2.7.5**

Changes since 2.7.3.

**Added**

- Added remote Windows instances with automatic Saved Games discovery, Config editing, and mission installation.
- Added a checklist to choose exactly which local and remote instances to update from a MIZ or Lua file.
- Added a Blue SAM tab when the Config includes Blue SAM templates.

**Changed**

- Changed Config imports to update selected instances and presets without creating backups.
- Changed newly added SAM entries to use defaults for each instance’s era while preserving existing selections.

**Fixed**

- Fixed files-only updates when DCS has a mission file open. The Manager offers a retry or lets you save a copy.
- Fixed inconsistent title bars and scrollbars in the import and remote dialogs, including flicker in the import preview.
