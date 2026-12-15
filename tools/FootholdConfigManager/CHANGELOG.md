# Foothold Config Manager 2.7.5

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
