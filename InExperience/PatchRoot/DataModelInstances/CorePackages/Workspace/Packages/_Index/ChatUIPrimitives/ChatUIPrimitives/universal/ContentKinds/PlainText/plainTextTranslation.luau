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