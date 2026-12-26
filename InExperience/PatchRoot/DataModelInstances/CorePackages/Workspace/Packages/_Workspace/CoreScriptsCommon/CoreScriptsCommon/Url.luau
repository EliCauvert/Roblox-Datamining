-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local Module = {}

local function getBaseDomain(Text: string): string
	local _, EndIndex = Text:find("%.")
	local Segment: string = Text:sub(EndIndex + 1)
	
	if Segment:sub(-1) ~= "/" then
		Segment ..= "/"
	end
	return Segment
end

local BaseUrl: string = game:GetService("ContentProvider").BaseUrl
local _, EndIndex = BaseUrl:find("%.")
local Segment: string = BaseUrl:sub(EndIndex + 1)

if Segment:sub(-1) ~= "/" then
	Segment ..= "/"
end
local Data = {
	GAME_URL = string.format("https://games.%s", Segment),
	RCS_URL = string.format("https://apis.rcs.%s", Segment),
	APIS_URL = string.format("https://apis.%s", Segment),
	ACCOUNT_SETTINGS_URL = string.format("https://accountsettings.%s", Segment),
	GAME_INTERNATIONALIZATION_URL = string.format("https://gameinternationalization.%s", Segment),
	LOCALE_URL = string.format("https://locale.%s", Segment),
	ROLES_URL = string.format("https://users.%s", Segment),
	CATALOG_URL = string.format("https://catalog.%s", Segment),
	CREATE_URL = string.format("https://create.%s", Segment),
	DEVELOP_URL = string.format("https://develop.%s", Segment)
}
setmetatable(Module, {
	__newindex = function(_, _, _) end,
	__index = function(_, p1)
		-- upvalues: Data (copy)
		return Data[p1]
	end
})

return Module