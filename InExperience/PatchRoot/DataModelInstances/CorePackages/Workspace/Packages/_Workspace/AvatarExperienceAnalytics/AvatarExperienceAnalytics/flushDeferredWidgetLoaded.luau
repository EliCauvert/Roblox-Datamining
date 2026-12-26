-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local GetUnifiedDeferredEventStoreModule = require(script.Parent.Store.getUnifiedDeferredEventStore)
local WidgetLoaded = require(script.Parent.UnifiedEventLogEnums).MarketplaceUnifiedAction.WIDGET_LOADED

return function()
	-- upvalues: GetUnifiedDeferredEventStoreModule (copy), WidgetLoaded (copy)
	local UnifiedDeferredEventStoreModule = GetUnifiedDeferredEventStoreModule(false)
	UnifiedDeferredEventStoreModule.markEntered()
	
	for _, Value in UnifiedDeferredEventStoreModule.takePending(WidgetLoaded) do
		Value()
	end
end