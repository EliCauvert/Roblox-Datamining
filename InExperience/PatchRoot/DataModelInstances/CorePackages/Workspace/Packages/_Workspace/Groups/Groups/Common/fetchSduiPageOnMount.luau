-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local SduiSharedUtilitiesModule = require(Parent.SduiSharedUtilities)
local _ = require(Parent.Signals)
local _ = require(Groups.Common.getGroupSduiPageConfig)
local RefreshSduiPageModule = require(Groups.Common.refreshSduiPage)
local SidebarChangeCountsModule = require(Groups.Common.sidebarChangeCounts)

return function(p1, p2, p3, Callback)
	-- upvalues: SidebarChangeCountsModule (copy), SduiSharedUtilitiesModule (copy), RefreshSduiPageModule (copy)
	local ConfigKey = p1.configKey
	local MissedWebViewReturnResult = Callback ~= nil and SidebarChangeCountsModule.missedWebViewReturn(ConfigKey, Callback(false))
	
	if MissedWebViewReturnResult or SidebarChangeCountsModule.isOutdated(ConfigKey) or SduiSharedUtilitiesModule.getSduiApiStore().isInFlight(ConfigKey) then
		RefreshSduiPageModule(p1, MissedWebViewReturnResult, p2, p3, Callback)
	else
		SidebarChangeCountsModule.fetchCounted(p1, p2, false, p3, Callback)
	end
end