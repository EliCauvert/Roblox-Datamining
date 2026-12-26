-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Parent = script.Parent.Parent
local Actions = Parent.Actions
local Parent1 = Parent.Parent
local EventStream = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventStream
local AnalyticsModule = require(Parent.Analytics)
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Features = if FFlagEnableNewBackpack then require(CorePackages.Workspace.Packages.System).Features else nil
local BackpackScriptModule = if FFlagEnableNewBackpack then nil else require(Parent1.BackpackScript)
local ShowMenuModule = require(Actions.ShowMenu)
local WithEventStreamResult = AnalyticsModule.new():withEventStream(EventStream.new(RbxAnalyticsService))

return function(_)
	-- upvalues: GuiService (copy), VRService (copy), FFlagEnableNewBackpack (copy), Features (copy), BackpackScriptModule (copy), WithEventStreamResult (copy), ShowMenuModule (copy)
	return function(p1)
		-- upvalues: GuiService (upval), VRService (upval), FFlagEnableNewBackpack (upval), Features (upval), BackpackScriptModule (upval), WithEventStreamResult (upval), ShowMenuModule (upval)
		if GuiService.MenuIsOpen then
			if not VRService.VREnabled then return end
			GuiService:SetMenuIsOpen(false, "VRMenu")
		end
		if FFlagEnableNewBackpack then
			Features.setVisibility(Features.FeatureName.Backpack, false)
			
			if Features.getVisibility(Features.FeatureName.Backpack) then return end
		else
			if BackpackScriptModule.IsOpen then
				BackpackScriptModule.OpenClose()
			end
			if BackpackScriptModule.IsOpen then return end
		end
		WithEventStreamResult:onMenuOpened()
		p1:dispatch(ShowMenuModule())
	end
end