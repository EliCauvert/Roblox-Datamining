-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.9ms ]]

local _ = require(script.Parent.Types)
local PlainTextContentModelModule = require(script.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PlainTextTypesModule = require(script.Parent.ContentKinds.PlainText.PlainTextTypes)
local PresetContentModelModule = require(script.Parent.ContentKinds.Preset.PresetContentModel)
local PresetTypesModule = require(script.Parent.ContentKinds.Preset.PresetTypes)
local EmojiTypesModule = require(script.Parent.ContentKinds.Emoji.EmojiTypes)
local EmojiContentModelModule = require(script.Parent.ContentKinds.Emoji.EmojiContentModel)

local function singleContentItem(p1) --[[ Line: 31 | Recovered 3 calls inlined by the compiler ]]
	if typeof(p1) ~= "table" then
		return nil
	end
	local Contents = p1.contents
	
	if typeof(Contents) == "table" and #Contents == 1 then
		local Content = Contents[1]
		
		return if typeof(Content) == "table" then Content else nil
	else
		return nil
	end
end

local function onlyField(List, p1)
	local Item = List[p1]
	
	if Item == nil then
		return nil
	end
	for i in List do
		if i ~= p1 then
			return nil
		end
	end
	return Item
end

local function isValidPlainTextPayload(p2): boolean --[[ Line: 60 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PlainTextTypesModule (copy)
	return PlainTextTypesModule.isValidDraft(p2) == true
end

local function isValidPresetPayload(p2): boolean --[[ Line: 65 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: PresetTypesModule (copy)
	return PresetTypesModule.isValidDraft(p2) == true
end

local function isValidEmojiPayload(p2): boolean --[[ Line: 70 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: EmojiTypesModule (copy)
	return EmojiTypesModule.isValidDraft(p2) == true
end

return {
	fromPlainText = function(p2)
		-- upvalues: PlainTextContentModelModule (copy)
		return {
			contents = { PlainTextContentModelModule.draftFromText(p2) }
		}
	end,
	fromPreset = function(p2, p3)
		-- upvalues: PresetContentModelModule (copy)
		return {
			contents = { PresetContentModelModule.draftFromPreset(p2, p3) }
		}
	end,
	toPlainText = function(p2)
		-- upvalues: PlainTextTypesModule (copy), singleContentItem (copy), isValidPlainTextPayload (copy)
		local SingleContentItemResult = singleContentItem(p2)
		if SingleContentItemResult == nil then
			return nil
		end
		local PlainText = SingleContentItemResult.plainText
		local v1 = nil
		
		if PlainText == nil then
			v1 = nil
		else
			for i in SingleContentItemResult do
				if i ~= "plainText" then
					v1 = nil
					return if isValidPlainTextPayload(v1) then v1.text else nil
				end
			end
			v1 = PlainText
		end
		return if isValidPlainTextPayload(v1) then v1.text else nil
	end,
	toPreset = function(p3)
		-- upvalues: PresetTypesModule (copy), singleContentItem (copy), isValidPresetPayload (copy)
		local SingleContentItemResult = singleContentItem(p3)
		if SingleContentItemResult == nil then
			return nil
		end
		local Preset = SingleContentItemResult.preset
		local v2 = nil
		
		if Preset == nil then
			v2 = nil
		else
			for i in SingleContentItemResult do
				if i ~= "preset" then
					v2 = nil
					return if isValidPresetPayload(v2) then v2 else nil
				end
			end
			v2 = Preset
		end
		return if isValidPresetPayload(v2) then v2 else nil
	end,
	fromEmoji = function(p4, p5)
		-- upvalues: EmojiContentModelModule (copy)
		return {
			contents = { EmojiContentModelModule.draftFromEmoji(p4, p5) }
		}
	end,
	toEmoji = function(p4)
		-- upvalues: EmojiTypesModule (copy), singleContentItem (copy), isValidEmojiPayload (copy)
		local SingleContentItemResult = singleContentItem(p4)
		if SingleContentItemResult == nil then
			return nil
		end
		local Emoji = SingleContentItemResult.emoji
		local v3 = nil
		
		if Emoji == nil then
			v3 = nil
		else
			for i in SingleContentItemResult do
				if i ~= "emoji" then
					v3 = nil
					return if isValidEmojiPayload(v3) then v3 else nil
				end
			end
			v3 = Emoji
		end
		return if isValidEmojiPayload(v3) then v3 else nil
	end
}