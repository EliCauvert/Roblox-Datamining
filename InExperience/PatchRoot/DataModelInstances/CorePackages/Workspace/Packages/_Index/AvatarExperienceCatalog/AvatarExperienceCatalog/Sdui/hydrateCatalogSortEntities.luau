-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.1ms ]]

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

local function getSortedEntries(p1: number)
	-- upvalues: DataHydrationModule (copy)
	local GetLastReceivedSortsFunction = DataHydrationModule.MarketplaceCatalogSort.getMarketplaceCatalogSortStore(false).getLastReceivedSorts
	
	if not GetLastReceivedSortsFunction then
		return nil
	end
	local LastReceivedSorts = GetLastReceivedSortsFunction(false)
	
	if not LastReceivedSorts or not next(LastReceivedSorts) then
		return nil
	end
	local List = {}
	
	for Id, LastReceivedSort in LastReceivedSorts do
		table.insert(List, { id = Id, data = LastReceivedSort })
	end
	table.sort(List, function(A, B): boolean
		return (A.data.hydrationPriority or 0) < (B.data.hydrationPriority or 0)
	end)
	
	if p1 then
		local List1 = {}
		
		for i = 1, math.min(#List, p1) do
			table.insert(List1, List[i])
		end
		List = List1
	end
	return List
end

local function collectContent(List)
	-- upvalues: CollectDedupedHydrationContentModule (copy)
	local T = {}
	local T1 = {}
	
	for _, Value in List do
		local Content = Value.data.content
		
		if Content then
			CollectDedupedHydrationContentModule(Content, T, T1, Value.data.hydrationCount)
		end
	end
	return T
end

local function groupContentByType(List)
	local T = {}
	
	for _, Value in List do
		local Text = tostring(Value.type)
		
		if not T[Text] then
			T[Text] = {}
		end
		table.insert(T[Text], Value)
	end
	return T
end

return function(Callback, p2, Callback1, p3, p4)
	-- upvalues: getSortedEntries (copy), PromiseModule (copy), collectContent (copy), groupContentByType (copy), BuildHydrationReduxPayloadModule (copy), Logging (copy)
	local SortedEntries = getSortedEntries(p4)
	
	if not SortedEntries then
		return PromiseModule.resolve()
	end
	local CollectContentResult = collectContent(SortedEntries)
	
	if #CollectContentResult == 0 then
		return PromiseModule.resolve()
	end
	local List = {}
	
	for _, Value in groupContentByType(CollectContentResult) do
		table.insert(List, (p3.HydrateWidgetContent(p2, Value):andThen(function(Result)
			-- upvalues: BuildHydrationReduxPayloadModule (upval), Value (copy), Callback (copy), Callback1 (copy)
			local ResponseBody = if Result then Result.responseBody else nil
			local HydratedContent = if ResponseBody then ResponseBody.hydratedContent else nil
			
			if HydratedContent ~= nil then
				Callback(Callback1((BuildHydrationReduxPayloadModule(HydratedContent, Value))))
			end
		end):catch(function(Err)
			-- upvalues: Logging (upval)
			Logging.warn("hydrateCatalogSortEntities: HydrateWidgetContent failed: " .. tostring(Err))
		end)))
	end
	return PromiseModule.allSettled(List)
end