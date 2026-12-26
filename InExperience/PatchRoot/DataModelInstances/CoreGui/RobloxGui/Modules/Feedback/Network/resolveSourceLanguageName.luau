-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

return function(List, LanguageCode)
	if List == nil or LanguageCode == nil then
		return nil
	end
	local Locale = nil
	for _, Value in pairs(List) do
		Locale = Value.locale
		
		if Locale and Locale.language and Locale.language.languageCode == LanguageCode then
			return Locale.language.name
		end
	end
	return nil
end