-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local FFlagExpChatMessageListTranslationAndRephraseModule = require(script:FindFirstAncestor("ChatUIPrimitives").Flags.FFlagExpChatMessageListTranslationAndRephrase)
local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.PlainTextTypes)
local Module = {
	detailFromText = function(FallbackText, p1)
		-- upvalues: FFlagExpChatMessageListTranslationAndRephraseModule (copy)
		local v1 = if FFlagExpChatMessageListTranslationAndRephraseModule then p1 else nil
		
		return {
			fallbackText = FallbackText,
			displayText = {
				text = FallbackText,
				locale = if v1 == nil then nil else v1.locale
			},
			translatedText = if v1 == nil then nil else v1.translatedText,
			originalText = if v1 == nil then nil else v1.originalText,
			wasRewritten = v1 ~= nil and v1.wasRewritten == true
		}
	end
}

function Module.fromText(FallbackText, p1)
	-- upvalues: Module (copy)
	return { plainText = Module.detailFromText(FallbackText, p1) }
end

function Module.draftFromText(Text)
	return { plainText = { text = Text } }
end

function Module.getDetail(p1)
	return p1.plainText
end

function Module.getDraft(p1)
	return p1.plainText
end

function Module.fromDraft(p1)
	-- upvalues: Module (copy)
	local Draft = Module.getDraft(p1)
	
	if Draft == nil then
		return nil
	else
		return Module.fromText(Draft.text)
	end
end

return Module