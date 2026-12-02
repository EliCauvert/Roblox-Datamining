local Groups = script:FindFirstAncestor("Groups")
local SduiSharedUtilitiesModule = require(Groups.Parent.SduiSharedUtilities)
local _ = require(Groups.Common.getGroupSduiPageConfig)
local RefreshSduiPageModule = require(Groups.Common.refreshSduiPage)
local SidebarChangeCountsModule = require(Groups.Common.sidebarChangeCounts)

return function(p1, p2, p3)
	-- upvalues: SidebarChangeCountsModule (copy), SduiSharedUtilitiesModule (copy), RefreshSduiPageModule (copy)
	local ConfigKey = p1.configKey
	
	if SidebarChangeCountsModule.isOutdated(ConfigKey) or SduiSharedUtilitiesModule.getSduiApiStore().isInFlight(ConfigKey) then
		RefreshSduiPageModule(p1, false, p2, p3)
		
		return
	else
		SidebarChangeCountsModule.fetchCounted(p1, p2, false, p3)
	end
end