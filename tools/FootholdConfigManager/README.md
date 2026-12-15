# Foothold Config Manager 2.7.5

This is the Windows desktop Manager source. The project builds the User edition by default. Run these commands from the repository root with the .NET 8 SDK on Windows.

```powershell
dotnet build tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release
dotnet publish tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release -r win-x64 --self-contained false -p:PublishSingleFile=true -p:PublishReadyToRun=false -p:DebugType=None -p:DebugSymbols=false -o manager-publish
```

The published EXE requires the .NET 8 Windows Desktop Runtime. Keep the sibling `tools/test-configs` folder for source and Admin builds that embed sample Configs. For a local Admin build, set `EmbeddedBuildMode.txt` to `admin` in a separate copy. Admin and Testing unlocks use their respective environment variables when configured. Remote credentials are entered at runtime and, when explicitly remembered, are stored in Windows Credential Manager.

## DCSServerBot web integration

A Foothold release offers **files-only updates** when it publishes both `foothold-files.json` and the script ZIP named in its `payload` section. Read them from the same GitHub release. The manifest identifies supported mission families, source versions, and the archive entries to replace. Verify the release tag, asset and payload hashes, the raw contract hash, and the installed MIZ's compatibility before changing it. The Manager checks the script cohort and mission/resource references. A filename or version label alone is insufficient. Use the full mission ZIP when the asset is absent, invalid, or the MIZ fails compatibility checks. Stage and verify the replacement as a copy if the server is using the original. [Foothold v6.7.2 release assets](https://github.com/leka1986/Lekas-Foothold/releases/tag/v6.7.2)

`foothold-weapon-catalog.json` is a separate asset. It has `schema: 1`, the matching `releaseTag`, and a `weaponIds` array. The desktop Manager merges those IDs into the warehouse weapon picker alongside the built-in IDs and any custom IDs already in the Config. Use it for picker choices and search. Warehouse stock and allowed quantities are managed separately.

The saved Config is Lua. The editor uses `@gui` comments and GUI metadata for labels, groups, controls, choices, and visibility. Some behavior is implemented in C#, including the custom AI Flights, aircraft and weapons, SAM, and warehouse editors, plus merge, validation, and migration rules. A web editor can start with the metadata-driven controls and port the special editors and rules it supports. Preserve unknown Lua values and comments when saving edits. See [ConfigDocument.cs](ConfigDocument.cs), [GuiMetadata.cs](GuiMetadata.cs), [MainForm.EditorSections.cs](MainForm.EditorSections.cs), [MissionFileUpdateService.cs](MissionFileUpdateService.cs), and [ReleaseWeaponCatalog.cs](ReleaseWeaponCatalog.cs).

## Validation

```powershell
dotnet run --project tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release -- --check "path/to/Foothold Config.lua"
dotnet run --project tools/FootholdConfigManager/FootholdConfigManager.csproj -c Release -- --audit "path/to/Foothold Config.lua" "manager-audit.log"
```

See [CHANGELOG.md](CHANGELOG.md) for user-facing changes and [SIGNED_RELEASE_SETUP.md](SIGNED_RELEASE_SETUP.md) for the optional signed release workflow.
