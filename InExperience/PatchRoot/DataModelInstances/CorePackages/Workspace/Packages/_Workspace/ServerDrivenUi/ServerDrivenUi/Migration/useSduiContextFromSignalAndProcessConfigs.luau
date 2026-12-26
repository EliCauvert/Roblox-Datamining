-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local SignalsReactModule = require(Parent.SignalsReact)
local UseSduiContextModule = require(ServerDrivenUi.System.useSduiContext)
local GetSduiFeedStoreModule = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local ProcessCollectionConfigModule = require(ServerDrivenUi.System.processCollectionConfig)
local GetItemCollectionKeyModule = require(ServerDrivenUi.DataStore.getItemCollectionKey)
local _ = require(Parent.SduiCoreSystem)

return function(p1, AppPage, p2)
	-- upvalues: ReactModule (copy), GetSduiFeedStoreModule (copy), SignalsReactModule (copy), UseSduiContextModule (copy), GetItemCollectionKeyModule (copy), ProcessCollectionConfigModule (copy)
	local UseSignalStateResult = SignalsReactModule.useSignalState((ReactModule.useMemo(function()
		-- upvalues: p2 (copy), GetSduiFeedStoreModule (upval), p1 (copy)
		return function(p3)
			-- upvalues: p2 (upval), GetSduiFeedStoreModule (upval), p1 (upval)
			if not p2 then
				return {}
			end
			local SduiFeedStoreModule = GetSduiFeedStoreModule(p1)
			local Templates = SduiFeedStoreModule.getTemplates(p3)
			local DataUpdatedTimestamp = SduiFeedStoreModule.getDataUpdatedTimestamp(p3)
			local UnprocessedItemCollections = {}
			
			for _, Value in if SduiFeedStoreModule.getItemCollectionKeys then SduiFeedStoreModule.getItemCollectionKeys(p3) else {} do
				local ItemCollection = SduiFeedStoreModule.getItemCollection(Value)
				
				if ItemCollection then
					UnprocessedItemCollections[Value] = ItemCollection(p3)
				end
			end
			return {
				templates = Templates,
				dataUpdatedTimestamp = DataUpdatedTimestamp,
				unprocessedItemCollections = UnprocessedItemCollections
			}
		end
	end, { p1, p2 })))
	local UseSduiContextModuleResult = UseSduiContextModule({
		appPage = AppPage,
		templates = UseSignalStateResult.templates,
		dataUpdatedTimestamp = UseSignalStateResult.dataUpdatedTimestamp
	})
	ReactModule.useEffect(function()
		-- upvalues: p2 (copy), GetSduiFeedStoreModule (upval), AppPage (copy), UseSignalStateResult (copy), GetItemCollectionKeyModule (upval), ProcessCollectionConfigModule (upval), UseSduiContextModuleResult (copy)
		if not p2 then return end
		local SduiFeedStoreModule = GetSduiFeedStoreModule(AppPage)
		local ItemCollections = {}
		
		if UseSignalStateResult.unprocessedItemCollections then
			for _, UnprocessedItemCollection in UseSignalStateResult.unprocessedItemCollections do
				ItemCollections[GetItemCollectionKeyModule(UnprocessedItemCollection.topicId, UnprocessedItemCollection.sortIndex)] = {
					sduiConfig = ProcessCollectionConfigModule(UnprocessedItemCollection.componentConfig, UnprocessedItemCollection.topicId, UseSduiContextModuleResult),
					dataUpdatedTimestamp = UseSignalStateResult.dataUpdatedTimestamp
				}
			end
			SduiFeedStoreModule.updateData({
				templates = UseSignalStateResult.templates,
				itemCollections = ItemCollections,
				dataUpdatedTimestamp = UseSignalStateResult.dataUpdatedTimestamp
			})
		end
	end, {
		UseSduiContextModuleResult, UseSignalStateResult.unprocessedItemCollections,
		UseSignalStateResult.templates, UseSignalStateResult.dataUpdatedTimestamp,
		AppPage, p2
	})
	
	return UseSduiContextModuleResult
end