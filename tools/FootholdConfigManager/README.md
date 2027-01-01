# Foothold Config Manager 2.9.3

This is the Windows desktop Manager source. The project builds the User edition by default. Run these commands from the repository root with the .NET 8 SDK on Windows.

```powershell
dotnet build tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release
dotnet publish tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release -r win-x64 --self-contained false -p:PublishSingleFile=true -p:PublishReadyToRun=false -p:DebugType=None -p:DebugSymbols=false -o manager-publish
```

The published EXE requires the .NET 8 Windows Desktop Runtime. Keep the sibling `tools/test-configs` folder for source and Admin builds that embed sample Configs. For a local Admin build, set `EmbeddedBuildMode.txt` to `admin` in a separate copy. Admin and Testing unlocks use their respective environment variables when configured. Remote credentials are entered at runtime and, when explicitly remembered, are stored in Windows Credential Manager.

## DCSServerBot web integration

The Manager prefers a verified mission update from `foothold-mission-updates-v2.json` or its earlier format when one covers the installed map and version. It checks the original and new release ZIPs and their missions, then reviews local changes before creating a copy. Files-only updates replace the bundled Foothold gameplay scripts, including any local edits to them. The Manager asks for confirmation before carrying over supported aircraft changes, custom missions or additional Lua scripts. It also flags changes to embedded Config settings for review. The mission keeps its weather, pictures, audio and briefing. By default, the copy keeps local stock except for warehouse entries attached to units removed by the update. If a custom mission keeps a modified ship, its local stock stays with it. Select **Use warehouses from the new mission** to replace stock and dynamic spawn assignments in the updated copies. This option requires a matching release mission for each selection. If a linked aircraft group is missing or has the wrong aircraft type, clear the option to keep your existing warehouses.

When no verified transition is listed, the Manager can still use a certified script-only update from `foothold-files.json` and its matching payload. A failed verification blocks the copy. A filename or version label alone never authorizes an update.

`foothold-weapon-catalog.json` is a separate asset. It has `schema: 1`, the matching `releaseTag`, and a `weaponIds` array. The desktop Manager merges those IDs into the warehouse weapon picker alongside the built-in IDs and any custom IDs already in the Config. Use it for picker choices and search. Warehouse stock and allowed quantities are managed separately.

The saved Config is Lua. The editor uses `@gui` comments and GUI metadata for labels, groups, controls, choices, and visibility. Some behavior is implemented in C#, including the custom AI Flights, aircraft and weapons, SAM, and warehouse editors, plus merge, validation, and migration rules. A web editor can start with the metadata-driven controls and port the special editors and rules it supports. Preserve unknown Lua values and comments when saving edits. See [ConfigDocument.cs](ConfigDocument.cs), [GuiMetadata.cs](GuiMetadata.cs), [MainForm.EditorSections.cs](MainForm.EditorSections.cs), [MissionFileUpdateService.cs](MissionFileUpdateService.cs), and [ReleaseWeaponCatalog.cs](ReleaseWeaponCatalog.cs).

## Desktop windows and tabs

- Use the Windows Open, Save and Browse dialogs for local files and folders in both editions. Keep the system dialog aliases in `MainForm.FilePicker.cs` so users retain Explorer shortcuts and pinned folders. Check both Update Config sources and multi-file MIZ selection after changes.
- Secondary windows use `ManagerDialog`, including ownerless startup prompts, mission and configuration review, the modeless update reminder, and the Weather and Admin dialogs. `ApplyDialogChrome` applies the palette. `ManagerDialog` installs the caption when the window opens. Keep dialog content access and sizing on `BodyControls` and `BodySize` when a caller changes it after the window opens.
- Designer, Mission Settings, and Config review use the AI Flights top-tab factory and renderer. AI Flights, Difficulty advanced, and Aircraft / Weapons already use that renderer. Keep page visibility, keyboard navigation, and the selected-page state in the tab control.
- The main application window keeps the system frame and the common Windows palette helper. The startup data-folder window has its own borderless frame. The embedded Weather workspace, splash, and loading radar have no system caption. High Contrast keeps the operating system frame on shared dialogs.
- Trace both modal and modeless paths, including shared factories, before building. Run the Admin stability test against the local source to detect new plain forms or native tab constructors. Open changed paths in both packaged editions where they are available and check dark and light mode, zoom, focus, and modal return values.

## Validation

```powershell
dotnet run --project tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release -- --check "path/to/Foothold Config.lua"
dotnet run --project tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release -- --audit "path/to/Foothold Config.lua" "manager-audit.log"
```

See [CHANGELOG.md](CHANGELOG.md) for user-facing changes and [SIGNED_RELEASE_SETUP.md](SIGNED_RELEASE_SETUP.md) for the optional signed release workflow.
