-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local _ = require(script.Parent.PlainTextTypes)

return {
	shouldOfferTranslation = function(p1, p2): boolean
		if p2 then
			local TranslatedText = p1.translatedText
			
			return TranslatedText ~= nil and (TranslatedText.text ~= "" and TranslatedText.text ~= p1.displayText.text)
		else
			return false
		end
	end,
	resolveDisplayText = function(p1, p2)
		local TranslatedText = p1.translatedText
		
		return if p2 and TranslatedText ~= nil and TranslatedText.text ~= "" then TranslatedText.text else p1.displayText.text
	end
}