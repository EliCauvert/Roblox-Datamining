-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local FFlagBuildFTUXChipInfiniteScroll = require(Parent.SharedFlags).FFlagBuildFTUXChipInfiniteScroll
local DecodeBuildSuggestionsResponseModule = require(script.Parent.decodeBuildSuggestionsResponse)
local GetDefaultAuthHeadersModule = require(script.Parent.Parent.Acp.getDefaultAuthHeaders)
local ResolveAcpUrlModule = require(script.Parent.Parent.Env.resolveAcpUrl)
local WithCsrfRetryModule = require(DataHydration.withCsrfRetry)

local function resolveBuildSuggestionsUrl(): string --[[ Line: 28 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ResolveAcpUrlModule (copy), UrlBase (copy)
	local SitetestNumber = ResolveAcpUrlModule.resolveCreatorAgentAcp().sitetestNumber
	
	return if SitetestNumber == nil then UrlBase.APIS .. "/creator-agents-service/v1/build/suggestions" else `https://apis.sitetest{SitetestNumber}.robloxlabs.com/creator-agents-service/v1/build/suggestions`
end

return function(p1)
	-- upvalues: GetDefaultAuthHeadersModule (copy), ResolveAcpUrlModule (copy), UrlBase (copy), FFlagBuildFTUXChipInfiniteScroll (copy), WithCsrfRetryModule (copy), HttpClientModule (copy), DecodeBuildSuggestionsResponseModule (copy), resolveBuildSuggestionsUrl (copy)
	local GetAuthHeaders = p1.getAuthHeaders or GetDefaultAuthHeadersModule
	local Data = if p1.selectedChip == nil then nil else { value = p1.selectedChip }
	local Config = { method = "POST", analyticsKey = "cas.build-suggestions" }
	local Url = p1.url
	
	if not Url then
		Url = resolveBuildSuggestionsUrl()
	end
	Config.url = Url
	Config.headers = GetAuthHeaders()
	Config.body = {
		prompt = p1.prompt,
		selected_chip = Data,
		seed = if FFlagBuildFTUXChipInfiniteScroll then p1.seed else nil,
		cursor = if FFlagBuildFTUXChipInfiniteScroll then p1.cursor else nil
	}
	Config.network = p1.network or WithCsrfRetryModule(HttpClientModule.createRequestInternalNetwork())
	Config.decode = DecodeBuildSuggestionsResponseModule
	
	return HttpClientModule.fetch(Config)
end