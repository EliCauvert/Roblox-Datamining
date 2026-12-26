-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local ExpChat = script:FindFirstAncestor("ExpChat")
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(ExpChat.Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local _ = require(ExpChat.Stores.GetPresetChatStore.createPresetChatStore)
local ConstantsModule = require(ExpChat.PresetChat.Constants)
local SearchMode = { Substring = 0, WordStart = 1 }
local CategoryGroups = nil
local v1 = nil

local function flatten(CategoryGroups)
	-- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy)
	local Values = {}
	local LowerValues = {}
	local PresetIdByValue = {}
	
	for _, CategoryGroup in CategoryGroups do
		for _, Category in CategoryGroup.categories do
			for _, Value in if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then Category.contents else Category.messages do
				if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint or Value.kind ~= "Emoji" then
					local Text = if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then Value.text else Value.value
					
					if PresetIdByValue[Text] == nil then
						PresetIdByValue[Text] = Value.presetId
						table.insert(Values, Text)
						table.insert(LowerValues, string.lower(Text))
					end
				end
			end
		end
	end
	return {
		values = Values,
		lowerValues = LowerValues,
		presetIdByValue = PresetIdByValue
	}
end

local function getCatalog(p1)
	-- upvalues: ConstantsModule (copy), v1 (ref), CategoryGroups (ref), flatten (copy)
	if not p1.getIsEnabled(false) or p1.getAccessLevel(false) ~= ConstantsModule.AccessLevel.Enabled then
		return nil
	end
	local CategoryGroups1 = p1.getCategoryGroups(false)
	
	if v1 == nil or CategoryGroups ~= CategoryGroups1 then
		CategoryGroups = CategoryGroups1
		v1 = flatten(CategoryGroups1)
	end
	return v1
end

local function getRank(Text: string, Pattern)
	local FoundAt: number? = string.find(Text, Pattern, 1, true)
	
	return if FoundAt == nil then nil elseif FoundAt == 1 then 1 elseif string.match(string.sub(Text, FoundAt - 1, FoundAt - 1), "%w") == nil then 2 else 3
end

local function getWordStartRank(Text: string, Pattern): number?
	local FoundAt: number? = string.find(Text, Pattern, 1, true)
	while FoundAt ~= nil do
		if FoundAt == 1 then
			return 1
		end
		if string.match(string.sub(Text, FoundAt - 1, FoundAt - 1), "%w") == nil then
			return 2
		end
		FoundAt = string.find(Text, Pattern, FoundAt + 1, true)
	end
	return nil
end

return {
	MIN_QUERY_LENGTH = 2,
	SearchMode = SearchMode,
	findMatchingPresets = function(p1, Text: string, p2)
		-- upvalues: getCatalog (copy), SearchMode (copy), getWordStartRank (copy), getRank (copy)
		if (utf8.len(Text) or #Text) < (if p2 and p2.minQueryLength then p2.minQueryLength else 2) then
			return {}
		end
		local PresetCooldownEndsAt = p1.getPresetCooldownEndsAt(false)
		
		if PresetCooldownEndsAt ~= nil and os.clock() < PresetCooldownEndsAt then
			return {}
		end
		local Catalog = getCatalog(p1)
		
		if Catalog == nil then
			return {}
		end
		local Lowered = string.lower(Text)
		local GetWordStartRank = if p2 and p2.mode == SearchMode.WordStart then getWordStartRank else getRank
		local List = {}
		
		for Index, LowerValue in Catalog.lowerValues do
			local WordStartRank = GetWordStartRank(LowerValue, Lowered)
			
			if WordStartRank ~= nil then
				table.insert(List, { rank = WordStartRank, index = Index })
			end
		end
		table.sort(List, function(A, B): boolean
			return if A.rank == B.rank then A.index < B.index else A.rank < B.rank
		end)
		local Buffer = table.create(#List)
		
		for _, Value in List do
			table.insert(Buffer, Catalog.values[Value.index])
		end
		return Buffer
	end,
	getPresetIdForValue = function(p3, p4)
		-- upvalues: getCatalog (copy)
		local Catalog = getCatalog(p3)
		
		return if Catalog == nil then nil else Catalog.presetIdByValue[p4]
	end
}