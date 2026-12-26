-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local ReactModule = require(Parent.React)
local TutilsModule = require(Parent.tutils)
local RoactUtilsModule = require(Parent.RoactUtils)
local _ = require(Parent.CollectionViews)
local UseSelectorFunction = RoactUtilsModule.Hooks.RoactRodux.useSelector
local SduiConfigReducerModule = require(ServerDrivenUi.Rodux.SduiConfigReducer)
local UseSduiContextModule = require(ServerDrivenUi.System.useSduiContext)
local GetSduiFeedStoreModule = require(ServerDrivenUi.DataStore.getSduiFeedStore)
local ProcessCollectionConfigModule = require(ServerDrivenUi.System.processCollectionConfig)
local GetItemCollectionKeyModule = require(ServerDrivenUi.DataStore.getItemCollectionKey)
local _ = require(Parent.SduiCoreSystem)
local FFlagLuaAppLayoutParamsInContext = require(Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext
local FFlagLuaAppUseEffectInSignalPreprocessing = require(Parent.SharedFlags).FFlagLuaAppUseEffectInSignalPreprocessing

return function(AppPage, p1, p2)
	-- upvalues: UseSelectorFunction (copy), SduiConfigReducerModule (copy), TutilsModule (copy), UseSduiContextModule (copy), FFlagLuaAppLayoutParamsInContext (copy), FFlagLuaAppUseEffectInSignalPreprocessing (copy), ReactModule (copy), GetSduiFeedStoreModule (copy), GetItemCollectionKeyModule (copy), ProcessCollectionConfigModule (copy)
	local p3 = p2 or AppPage
	local UseSelectorResult = UseSelectorFunction(function(p4)
		-- upvalues: SduiConfigReducerModule (upval), p3 (copy)
		local T = {}
		local PersonalizationEntry = p4.Personalization[SduiConfigReducerModule.key][p3]
		
		if PersonalizationEntry then
			T.templates = PersonalizationEntry.rootConfig and PersonalizationEntry.rootConfig.templates or nil
			T.dataUpdatedTimestamp = PersonalizationEntry.dataUpdatedTimestamp
			T.itemCollections = PersonalizationEntry.itemCollections
		end
		return T
	end, TutilsModule.shallowEqual)
	local UseSduiContextModuleResult = UseSduiContextModule({
		appPage = AppPage,
		templates = UseSelectorResult.templates,
		dataUpdatedTimestamp = UseSelectorResult.dataUpdatedTimestamp,
		pageLayoutConfig = if FFlagLuaAppLayoutParamsInContext then p1 else nil
	});
	(if FFlagLuaAppUseEffectInSignalPreprocessing then ReactModule.useEffect else ReactModule.useLayoutEffect)(function()
		-- upvalues: GetSduiFeedStoreModule (upval), p3 (copy), UseSelectorResult (copy), GetItemCollectionKeyModule (upval), ProcessCollectionConfigModule (upval), UseSduiContextModuleResult (copy)
		local SduiFeedStoreModule = GetSduiFeedStoreModule(p3)
		local ItemCollections = {}
		
		if UseSelectorResult.itemCollections then
			for _, ItemCollection in UseSelectorResult.itemCollections do
				ItemCollections[GetItemCollectionKeyModule(ItemCollection.topicId, ItemCollection.sortIndex)] = {
					sduiConfig = ProcessCollectionConfigModule(ItemCollection.sduiConfig, ItemCollection.topicId, UseSduiContextModuleResult),
					dataUpdatedTimestamp = ItemCollection.dataUpdatedTimestamp
				}
			end
			SduiFeedStoreModule.updateData({
				templates = UseSelectorResult.templates,
				itemCollections = ItemCollections,
				dataUpdatedTimestamp = UseSelectorResult.dataUpdatedTimestamp
			})
		end
		return function() end
	end, {
		UseSduiContextModuleResult,
		UseSelectorResult.itemCollections,
		UseSelectorResult.templates,
		UseSelectorResult.dataUpdatedTimestamp,
		p3
	})
	
	return UseSduiContextModuleResult
end