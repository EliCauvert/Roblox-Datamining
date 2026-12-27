local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local DecodeBuildGameCardsResponseModule = require(script.Parent.decodeBuildGameCardsResponse)
local GetDefaultAuthHeadersModule = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local ResolveCasApiUrlModule = require(script.Parent.Parent.Env.resolveCasApiUrl)

local function buildRequestUrl(p1)
	-- upvalues: ResolveCasApiUrlModule (copy), UrlBuilder (copy)
	local Url = p1.url or ResolveCasApiUrlModule("/creator-agents-service/v1/build/game-cards")
	local t = {}
	
	if p1.limit ~= nil then
		t.limit = tostring(p1.limit)
	end
	if p1.seed ~= nil and p1.seed ~= "" then
		t.seed = p1.seed
	end
	if p1.cursor ~= nil and p1.cursor ~= "" then
		t.cursor = p1.cursor
	end
	return if next(t) == nil then Url else UrlBuilder.addQueryString(Url, t)
end

return function(p1)
	-- upvalues: GetDefaultAuthHeadersModule (copy), buildRequestUrl (copy), DecodeBuildGameCardsResponseModule (copy), HttpClientModule (copy)
	local P1 = p1 or {}
	
	return HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "cas.build-game-cards",
		url = buildRequestUrl(P1),
		headers = (P1.getAuthHeaders or GetDefaultAuthHeadersModule)(),
		network = P1.network,
		decode = DecodeBuildGameCardsResponseModule
	})
end