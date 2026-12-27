local FFlagExpChatMessageListTranslationAndRephraseModule = require(script:FindFirstAncestor("ChatUIPrimitives").Flags.FFlagExpChatMessageListTranslationAndRephrase)
local _ = require(script.Parent.Parent.Parent.Types)
local _ = require(script.Parent.PlainTextTypes)
local PlainTextContentModelModule = {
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

function PlainTextContentModelModule.fromText(FallbackText, p1)
	-- upvalues: PlainTextContentModelModule (copy)
	return {
		plainText = PlainTextContentModelModule.detailFromText(FallbackText, p1)
	}
end

function PlainTextContentModelModule.draftFromText(Text)
	return { plainText = { text = Text } }
end

function PlainTextContentModelModule.getDetail(p1)
	return p1.plainText
end

function PlainTextContentModelModule.getDraft(p1)
	return p1.plainText
end

function PlainTextContentModelModule.fromDraft(p1)
	-- upvalues: PlainTextContentModelModule (copy)
	local Draft = PlainTextContentModelModule.getDraft(p1)
	
	return if Draft == nil then nil else PlainTextContentModelModule.fromText(Draft.text)
end

return PlainTextContentModelModule