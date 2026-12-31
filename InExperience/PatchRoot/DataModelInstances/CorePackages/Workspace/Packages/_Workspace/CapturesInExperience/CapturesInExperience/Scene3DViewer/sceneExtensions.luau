local Parent = script.Parent.Parent
local _ = require(script.Parent.Types)
local SnapshotEnvironmentModule = require(script.Parent.snapshotEnvironment)
local SnapshotTerrainModule = require(script.Parent.snapshotTerrain)
local FFlagCapturesGalleryScene3DViewerEnvironmentModule = require(Parent.Flags.FFlagCapturesGalleryScene3DViewerEnvironment)
local FFlagCapturesInExpScene3DSnapshotTerrainModule = require(Parent.Flags.FFlagCapturesInExpScene3DSnapshotTerrain)
local SceneExtensionsModule = {
	require(script.Parent.hideLiveExperienceGui),
	(require(script.Parent.experienceGuiOverlay))
}

if FFlagCapturesGalleryScene3DViewerEnvironmentModule then
	table.insert(SceneExtensionsModule, SnapshotEnvironmentModule)
end
if FFlagCapturesInExpScene3DSnapshotTerrainModule then
	table.insert(SceneExtensionsModule, SnapshotTerrainModule)
end
return SceneExtensionsModule