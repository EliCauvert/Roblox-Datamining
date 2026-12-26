-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local LocalizationService = game:GetService("LocalizationService")

return function(Text: string, p1)
	-- upvalues: LocalizationService (copy)
	local RobloxLocaleId = LocalizationService.RobloxLocaleId
	local Year = p1:ToLocalTime().Year
	
	return Text:gsub("{date}", p1:FormatLocalTime(if DateTime.now():ToLocalTime().Year < Year then "ll" else "ddd, MMM DD", RobloxLocaleId)):gsub("{time}", p1:FormatLocalTime("LT", RobloxLocaleId))
end