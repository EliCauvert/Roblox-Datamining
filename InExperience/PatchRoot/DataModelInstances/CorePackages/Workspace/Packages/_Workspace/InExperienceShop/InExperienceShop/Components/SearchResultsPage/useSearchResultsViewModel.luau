-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.1ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
local ReactModule = require(InExperienceShop.Parent.React)
local ConstantsModule = require(InExperienceShop.Constants)
local _ = require(InExperienceShop.Types)
local FFlagShopUseFuzzySearchModule = require(InExperienceShop.Flags.FFlagShopUseFuzzySearch)
local _ = require(script.Parent.SearchResultsView)
local SearchMatchersModule = require(script.Parent.searchMatchers)
local T = {}

local function compositeKey(p1): string --[[ Line: 37 | Recovered 1 call inlined by the compiler ]]
	return p1.id .. "|" .. tostring(p1.itemType)
end

local function collectUniqueItems(Sections)
	-- upvalues: compositeKey (copy)
	local T = {}
	local List = {}
	
	for _, Section in Sections do
		for _, Item in Section.items do
			local CompositeKeyResult: string = compositeKey(Item)
			
			if not T[CompositeKeyResult] then
				T[CompositeKeyResult] = true
				table.insert(List, Item)
			end
		end
	end
	return List
end

local function computeState(CommittedQuery, Count): string --[[ Line: 58 | Recovered 1 call inlined by the compiler ]]
	return if CommittedQuery == "" then "hint" elseif Count == 0 then "empty" else "results"
end

return function(Frame)
	-- upvalues: ReactModule (copy), collectUniqueItems (copy), FFlagShopUseFuzzySearchModule (copy), SearchMatchersModule (copy), ConstantsModule (copy), T (copy), computeState (copy)
	local CommittedQuery = Frame.committedQuery
	local Sections = Frame.sections
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: CommittedQuery (copy), collectUniqueItems (upval), Sections (copy), FFlagShopUseFuzzySearchModule (upval), SearchMatchersModule (upval), ConstantsModule (upval)
		if CommittedQuery == "" then
			return {}
		else
			local CollectUniqueItemsResult = collectUniqueItems(Sections)
			
			return (if FFlagShopUseFuzzySearchModule then SearchMatchersModule.fuzzyMatch else SearchMatchersModule.substringMatch)(CollectUniqueItemsResult, CommittedQuery, ConstantsModule.MAX_SEARCH_RESULTS)
		end
	end, { Sections, CommittedQuery })
	local Smallest = math.min(Frame.itemsPerRow, ConstantsModule.ITEMS_PER_SECTION)
	local ItemsPerRow = Frame.itemsPerRow
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseMemoResult (copy), T (upval), Smallest (copy)
		if #UseMemoResult == 0 then
			return T
		end
		local List = {}
		
		for i = 1, #UseMemoResult, Smallest do
			local T1 = {}
			table.move(UseMemoResult, i, math.min(i + Smallest - 1, #UseMemoResult), 1, T1)
			table.insert(List, T1)
		end
		return List
	end, { UseMemoResult, Smallest })
	local CountUseMemoResult1 = #UseMemoResult1
	
	return {
		rows = UseMemoResult1,
		columnCount = ItemsPerRow,
		onItemActivated = Frame.onItemActivated,
		LayoutOrder = Frame.LayoutOrder,
		state = computeState(CommittedQuery, CountUseMemoResult1)
	}
end