-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local IsSpatialFunction = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local ServiceModule = require(Chrome.Service)
local ChromeUtilsModule = require(Chrome.ChromeShared.Service.ChromeUtils)
local CommonIconModule = require(Chrome.Integrations.CommonIcon)
local MappedSignal = ChromeUtilsModule.MappedSignal
local Available = if IsSpatialFunction() then ServiceModule.AvailabilitySignal.Available else ServiceModule.AvailabilitySignal.Unavailable
local NewSignal = Signal.new()
local NewMappedSignal = MappedSignal.new(NewSignal, function()
	-- upvalues: VRHub (copy)
	return VRHub.SafetyBubble and VRHub.SafetyBubble.enabled
end)

if VRHub.SafetyBubble then
	VRHub.SafetyBubble.Toggled.Event:Connect(function()
		-- upvalues: NewSignal (copy)
		NewSignal:fire()
	end)
end
return (ServiceModule:register({
	id = "vr_safety_bubble",
	label = "CoreScripts.VRFTUX.Heading.SafetyBubble.Title",
	initialAvailability = Available,
	isActivated = NewMappedSignal,
	activated = function()
		-- upvalues: VRHub (copy), RbxAnalyticsService (copy)
		VRHub:ToggleSafetyBubble()
		RbxAnalyticsService:ReportCounter("VR-BottomBar-Safety")
	end,
	components = {
		Icon = function()
			-- upvalues: CommonIconModule (copy), NewMappedSignal (copy)
			return CommonIconModule("rbxasset://textures/ui/MenuBar/icon_safety_off.png", "rbxasset://textures/ui/MenuBar/icon_safety_on.png", NewMappedSignal)
		end
	}
}))