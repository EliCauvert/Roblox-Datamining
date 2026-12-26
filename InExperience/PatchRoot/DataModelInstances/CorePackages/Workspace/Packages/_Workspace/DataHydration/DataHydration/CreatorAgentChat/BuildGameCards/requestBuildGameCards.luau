-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local DecodeBuildGameCardsResponseModule = require(script.Parent.decodeBuildGameCardsResponse)
local GetDefaultAuthHeadersModule = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local ResolveCasApiUrlModule = require(script.Parent.Parent.Env.resolveCasApiUrl)

local function buildRequestUrl(p1)
	-- upvalues: ResolveCasApiUrlModule (copy), UrlBuilder (copy)
	local Url = p1.url or ResolveCasApiUrlModule("/creator-agents-service/v1/build/game-cards")
	local T = {}
	
	if p1.limit ~= nil then
		T.limit = tostring(p1.limit)
	end
	if p1.seed ~= nil and p1.seed ~= "" then
		T.seed = p1.seed
	end
	if p1.cursor ~= nil and p1.cursor ~= "" then
		T.cursor = p1.cursor
	end
	if next(T) == nil then
		return Url
	else
		return UrlBuilder.addQueryString(Url, T)
	end
end

return function(p1)
	-- upvalues: GetDefaultAuthHeadersModule (copy), buildRequestUrl (copy), DecodeBuildGameCardsResponseModule (copy), HttpClientModule (copy)
	local p2 = p1 or {}
	
	return HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "cas.build-game-cards",
		url = buildRequestUrl(p2),
		headers = (p2.getAuthHeaders or GetDefaultAuthHeadersModule)(),
		network = p2.network,
		decode = DecodeBuildGameCardsResponseModule
	})
end