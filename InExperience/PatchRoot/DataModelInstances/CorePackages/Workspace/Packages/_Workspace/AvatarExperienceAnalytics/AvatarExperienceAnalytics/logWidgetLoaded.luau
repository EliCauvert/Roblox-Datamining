-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local _ = require(Parent.AvatarExperienceModel)
local AvatarExperienceFlagsModule = require(Parent.AvatarExperienceFlags)
local _ = require(Parent.UnifiedEventEnums)
local FFlagAXDeferWidgetLoadedUntilMarketplaceEntered = AvatarExperienceFlagsModule.FFlagAXDeferWidgetLoadedUntilMarketplaceEntered
local FFlagAXLimitWidgetLoadedItemCount = AvatarExperienceFlagsModule.FFlagAXLimitWidgetLoadedItemCount
local FIntAXWidgetLoadedItemCountLimit = AvatarExperienceFlagsModule.FIntAXWidgetLoadedItemCountLimit
local FFlagAXUnifiedEventCounters = AvatarExperienceFlagsModule.FFlagAXUnifiedEventCounters
local UnifiedEventLogEnumsModule = require(script.Parent.UnifiedEventLogEnums)
local SendUnifiedEventLogModule = require(script.Parent.sendUnifiedEventLog)
local GetUnifiedDeferredEventStoreModule = require(script.Parent.Store.getUnifiedDeferredEventStore)
local WidgetLoaded = UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.WIDGET_LOADED

local function logWidgetLoaded(List, RequestId, Callback)
	-- upvalues: FFlagAXDeferWidgetLoadedUntilMarketplaceEntered (copy), GetUnifiedDeferredEventStoreModule (copy), WidgetLoaded (copy), logWidgetLoaded (copy), FFlagAXUnifiedEventCounters (copy), FFlagAXLimitWidgetLoadedItemCount (copy), FIntAXWidgetLoadedItemCountLimit (copy), SendUnifiedEventLogModule (copy), UnifiedEventLogEnumsModule (copy)
	if FFlagAXDeferWidgetLoadedUntilMarketplaceEntered then
		local UnifiedDeferredEventStoreModule = GetUnifiedDeferredEventStoreModule(false)
		
		if not UnifiedDeferredEventStoreModule.isEntered(false) then
			UnifiedDeferredEventStoreModule.enqueue(WidgetLoaded, function()
				-- upvalues: logWidgetLoaded (upval), List (copy), RequestId (copy), FFlagAXUnifiedEventCounters (upval), Callback (copy)
				logWidgetLoaded(List, RequestId, if FFlagAXUnifiedEventCounters then Callback else nil)
			end)
			
			return
		end
	end
	local CallbackResult = if FFlagAXUnifiedEventCounters and Callback ~= nil then Callback() else nil
	
	for GridPositionRow, Value in List do
		local List1 = {}
		local List2 = {}
		local List3 = {}
		
		if Value.content then
			for _, Value1 in Value.content do
				if FFlagAXLimitWidgetLoadedItemCount and FIntAXWidgetLoadedItemCountLimit <= #List3 then break end
				if Value1.type == "Asset" then
					table.insert(List1, Value1.id)
				elseif Value1.type == "Bundle" then
					table.insert(List2, Value1.id)
				end
				table.insert(List3, Value1.id)
			end
		end
		SendUnifiedEventLogModule({
			gridPositionColumn = 1,
			action = UnifiedEventLogEnumsModule.MarketplaceUnifiedAction.WIDGET_LOADED,
			surface = if FFlagAXUnifiedEventCounters then CallbackResult else nil,
			requestId = RequestId,
			widgetId = Value.id,
			widgetType = Value.type,
			themeId = Value.tagId,
			gridPositionRow = GridPositionRow,
			assetIds = table.concat(List1, ","),
			bundleIds = table.concat(List2, ","),
			widgetItemIds = table.concat(List3, ",")
		})
	end
end

return logWidgetLoaded