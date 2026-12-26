-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local CorePackages = game:GetService("CorePackages")

if require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled then
	return true
elseif require(RobloxGui.Modules.Flags.FFlagEnableSpatialRobloxGui) then
	local IXPServiceWrapper = require(CorePackages.Workspace.Packages.IxpServiceWrapper).IXPServiceWrapper
	local FStringSpatialRobloxUIIXPLayerNameModule = require(RobloxGui.Modules.Flags.FStringSpatialRobloxUIIXPLayerName)
	local FStringSpatialRobloxUIIXPUITypeVariableNameModule = require(RobloxGui.Modules.Flags.FStringSpatialRobloxUIIXPUITypeVariableName)
	local FStringSpatialRobloxUIIXPSpatialUIVariantValueModule = require(RobloxGui.Modules.Flags.FStringSpatialRobloxUIIXPSpatialUIVariantValue)
	
	return IXPServiceWrapper:GetLayerData(FStringSpatialRobloxUIIXPLayerNameModule)[FStringSpatialRobloxUIIXPUITypeVariableNameModule] == FStringSpatialRobloxUIIXPSpatialUIVariantValueModule
else
	return false
end