local LocalizationService = game:GetService("LocalizationService")

return table.freeze({
	toTemplateLocale = function(Text: string): string
		return (string.gsub(string.lower(Text), "-", "_"))
	end,
	currentLocaleId = function()
		-- upvalues: LocalizationService (copy)
		return LocalizationService.RobloxLocaleId
	end,
	current = function(): string
		-- upvalues: LocalizationService (copy)
		return (string.gsub(string.lower(LocalizationService.RobloxLocaleId), "-", "_"))
	end,
	FALLBACK = string.gsub(string.lower("en-us"), "-", "_")
})