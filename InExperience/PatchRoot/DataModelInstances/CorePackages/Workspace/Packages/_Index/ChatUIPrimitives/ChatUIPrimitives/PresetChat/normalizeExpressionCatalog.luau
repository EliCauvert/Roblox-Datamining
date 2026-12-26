-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint = require(ChatUIPrimitives.Parent.SharedFlags).EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint
local _ = require(ChatUIPrimitives.UniversalMessage.Types)

local function mapPreset(PresetId, Text, PresetVersion)
	if type(PresetId) ~= "string" or PresetId == "" or type(Text) ~= "string" then
		return nil
	end
	local PresetInfo = { kind = "preset", presetId = PresetId, text = Text }
	
	if type(PresetVersion) == "string" then
		PresetInfo.presetVersion = PresetVersion
	end
	return { content = PresetInfo }
end

local function mapEmoji(EmojiInfo)
	local EmoteId = EmojiInfo.emoteId
	
	if type(EmoteId) ~= "string" or EmoteId == "" then
		return nil
	end
	local EmojiInfo1 = { kind = "emoji", emojiId = EmoteId }
	
	if type(EmojiInfo.unicode) == "string" then
		EmojiInfo1.unicode = EmojiInfo.unicode
	end
	if type(EmojiInfo.name) == "string" then
		EmojiInfo1.name = EmojiInfo.name
	end
	return { content = EmojiInfo1 }
end

local function mapContentsItem(PresetInfo) --[[ Line: 55 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: mapPreset (copy), mapEmoji (copy)
	return if type(PresetInfo) == "table" then if PresetInfo.kind == "Preset" then mapPreset(PresetInfo.presetId, PresetInfo.text, PresetInfo.presetVersion) elseif PresetInfo.kind == "Emoji" then mapEmoji(PresetInfo) else nil else nil
end

local function mapMessageItem(p1) --[[ Line: 68 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: mapPreset (copy)
	return if type(p1) == "table" then mapPreset(p1.presetId, p1.value, nil) else nil
end

local function mapCategory(p1)
	-- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy), mapPreset (copy), mapEmoji (copy), mapContentsItem (copy), mapMessageItem (copy)
	if type(p1) ~= "table" then
		return nil
	end
	local CategoryId = p1.categoryId
	
	if type(CategoryId) ~= "string" or CategoryId == "" then
		return nil
	end
	local Contents = if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then p1.contents else p1.messages
	
	if type(Contents) ~= "table" then
		return nil
	end
	local Items = {}
	
	for _, Content in Contents do
		local MapContentsItemResult = if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then mapContentsItem(Content) else mapMessageItem(Content)
		
		if MapContentsItemResult ~= nil then
			table.insert(Items, MapContentsItemResult)
		end
	end
	if #Items == 0 then
		return nil
	end
	local Data = { categoryId = CategoryId, items = Items }
	local Name = p1.name
	
	if type(Name) == "string" then
		Data.name = Name
	end
	return Data
end

local function mapGroup(p2)
	-- upvalues: mapCategory (copy)
	if type(p2) ~= "table" then
		return nil
	end
	local CategoryGroupId = p2.categoryGroupId
	
	if type(CategoryGroupId) ~= "string" or CategoryGroupId == "" then
		return nil
	end
	if type(p2.categories) ~= "table" then
		return nil
	end
	local Categories = {}
	
	for _, Category in p2.categories do
		local MapCategoryResult = mapCategory(Category)
		
		if MapCategoryResult ~= nil then
			table.insert(Categories, MapCategoryResult)
		end
	end
	if #Categories == 0 then
		return nil
	end
	local Data = {
		categoryGroupId = CategoryGroupId,
		categories = Categories
	}
	local Name = p2.name
	
	if type(Name) == "string" then
		Data.name = Name
	end
	local FooterText = p2.footerText
	
	if type(FooterText) == "string" and FooterText ~= "" then
		Data.footerText = FooterText
	end
	return Data
end

local function statusFromAccessLevel(Status) --[[ Line: 151 | Recovered 1 call inlined by the compiler ]]
	return if Status == "Enabled" then "enabled" elseif Status == "ReadOnly" or Status == "Disabled" then "disabled" else nil
end

return function(p3)
	-- upvalues: EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint (copy), mapGroup (copy), statusFromAccessLevel (copy)
	if type(p3) ~= "table" then
		return nil
	end
	local Status = if EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint then p3.status else p3.accessLevel
	
	if type(Status) ~= "string" then
		return nil
	end
	local StatusFromAccessLevelResult = statusFromAccessLevel(Status)
	
	if StatusFromAccessLevelResult == nil then
		return nil
	end
	local Version = p3.version
	
	if not EngineFeaturePresetChatUseExpressionTrayOptionsEndpoint and Status ~= "Disabled" and (type(Version) ~= "string" or Version == "") then
		return nil
	end
	local CategoryGroups = {}
	
	if type(p3.categoryGroups) == "table" then
		for _, CategoryGroup in p3.categoryGroups do
			local MapGroupResult = mapGroup(CategoryGroup)
			
			if MapGroupResult ~= nil then
				table.insert(CategoryGroups, MapGroupResult)
			end
		end
	end
	return {
		status = StatusFromAccessLevelResult,
		categoryGroups = CategoryGroups,
		version = if type(Version) == "string" then Version else ""
	}
end