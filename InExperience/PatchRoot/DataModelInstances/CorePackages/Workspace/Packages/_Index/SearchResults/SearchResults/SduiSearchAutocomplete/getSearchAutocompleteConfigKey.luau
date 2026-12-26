-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")

return function(Input): string
	-- upvalues: HttpService (copy), LocalizationService (copy)
	return string.format("SearchAutocomplete-%s-%s", HttpService:UrlEncode(LocalizationService.RobloxLocaleId), HttpService:UrlEncode(Input))
end