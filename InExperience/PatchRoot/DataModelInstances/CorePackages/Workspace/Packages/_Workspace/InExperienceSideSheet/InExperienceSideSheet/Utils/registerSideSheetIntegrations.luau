-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local _ = require(InExperienceSideSheet.Parent.Chrome)
local GetIntegrationsStoreModule = require(InExperienceSideSheet.Stores.GetIntegrationsStore)

return function(p1)
	-- upvalues: GetIntegrationsStoreModule (copy)
	local IntegrationsStoreModule = GetIntegrationsStoreModule()
	IntegrationsStoreModule.setUnibarIntegrations(p1.unibarIntegrations)
	IntegrationsStoreModule.setAboveFoldIntegrations(p1.aboveFoldIntegrations)
	IntegrationsStoreModule.setBelowFoldIntegrations(p1.belowFoldIntegrations)
	IntegrationsStoreModule.setSessionActionIntegrations(p1.sessionActionIntegrations)
	IntegrationsStoreModule.setScrollableContentTopWidgetIntegrations(p1.scrollableContentTopWidgetIntegrations)
	IntegrationsStoreModule.setScrollableContentBottomWidgetIntegrations(p1.scrollableContentBottomWidgetIntegrations)
end