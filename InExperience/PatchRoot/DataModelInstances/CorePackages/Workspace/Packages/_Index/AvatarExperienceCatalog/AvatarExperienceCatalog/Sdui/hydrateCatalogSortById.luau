-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local Parent = AvatarExperienceCatalog.Parent
local _ = require(Parent.AvatarExperienceRodux)
local DataHydrationModule = require(Parent.DataHydration)
local PromiseModule = require(Parent.Promise)
local Logging = require(Parent.AppCommonLib).Logging
local _ = require(Parent.Http)
local _ = require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)
local CollectDedupedHydrationContentModule = require(AvatarExperienceCatalog.Sdui.Utils.collectDedupedHydrationContent)
local BuildHydrationReduxPayloadModule = require(AvatarExperienceCatalog.Sdui.Utils.buildHydrationReduxPayload)

return function(Callback, p1, Callback1, p2, p3, p4)
	-- upvalues: DataHydrationModule (copy), PromiseModule (copy), CollectDedupedHydrationContentModule (copy), BuildHydrationReduxPayloadModule (copy), Logging (copy)
	local MarketplaceCatalogSort = DataHydrationModule.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).getMarketplaceCatalogSort(p3)
	local DataResult = if MarketplaceCatalogSort and MarketplaceCatalogSort.data then MarketplaceCatalogSort.data(false) else nil
	
	if not DataResult or not DataResult.content then
		return PromiseModule.resolve()
	end
	local T = {}
	CollectDedupedHydrationContentModule(DataResult.content, T, {}, nil)
	local List = nil
	
	if p4 then
		List = {}
		
		for _, Value in T do
			local v1 = p4[tostring(Value.type)]
			
			if not v1 or not v1[tostring(Value.id)] then
				table.insert(List, Value)
			end
		end
	else
		List = T
	end
	if #List == 0 then
		return PromiseModule.resolve()
	else
		return p2.HydrateWidgetContent(p1, List):andThen(function(Result)
			-- upvalues: BuildHydrationReduxPayloadModule (upval), List (ref), Callback (copy), Callback1 (copy)
			local ResponseBody = if Result then Result.responseBody else nil
			local HydratedContent = if ResponseBody then ResponseBody.hydratedContent else nil
			
			if HydratedContent ~= nil then
				Callback(Callback1((BuildHydrationReduxPayloadModule(HydratedContent, List))))
			end
		end):catch(function(Err)
			-- upvalues: Logging (upval), p3 (copy)
			Logging.warn("hydrateCatalogSortById: HydrateWidgetContent failed for sort " .. p3 .. ": " .. tostring(Err))
		end)
	end
end