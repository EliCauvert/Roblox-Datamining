-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local ContentProvider = game:GetService("ContentProvider")
local function parseBaseUrlInformation()
	-- upvalues: ContentProvider (copy)
	local BaseUrl = ContentProvider.BaseUrl
	
	if BaseUrl:sub(#BaseUrl) ~= "/" then
		BaseUrl ..= "/"
	end
	local _, EndIndex = BaseUrl:find("://")
	assert(type(EndIndex) == "number", "Expected schemeEnd to be a number")
	local StartIndex, EndIndex1 = BaseUrl:find("%.", EndIndex + 1)
	assert(type(StartIndex) == "number", "Expected prefixIndex to be a number")
	assert(type(EndIndex1) == "number", "Expected prefixEnd to be a number")
	
	return BaseUrl, BaseUrl:sub(EndIndex + 1, StartIndex - 1), (BaseUrl:sub(EndIndex1 + 1))
end

local _, _, v1 = parseBaseUrlInformation()

return function(p1): string
	-- upvalues: v1 (copy)
	return string.format("https://%s.%s", p1, v1)
end