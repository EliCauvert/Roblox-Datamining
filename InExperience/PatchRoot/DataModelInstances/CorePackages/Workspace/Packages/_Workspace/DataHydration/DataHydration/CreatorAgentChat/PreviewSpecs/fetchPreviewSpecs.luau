-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local ResolveAcpUrlModule = require(script.Parent.Parent.Env.resolveAcpUrl)
local DecodePreviewSpecsModule = require(script.Parent.decodePreviewSpecs)
local _ = require(script.Parent.PreviewSpecsTypes)

local function getDefaultBaseUrl() --[[ Line: 21 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: ResolveAcpUrlModule (copy), UrlBase (copy)
	local SitetestNumber = ResolveAcpUrlModule.resolveCreatorAgentAcp().sitetestNumber
	
	return if SitetestNumber == nil then UrlBase.APIS else `https://apis.sitetest{SitetestNumber}.robloxlabs.com`
end

return function(p1)
	-- upvalues: HttpClientModule (copy), ResolveAcpUrlModule (copy), UrlBase (copy), DecodePreviewSpecsModule (copy), getDefaultBaseUrl (copy)
	local p2 = p1 or {}
	local FetchFunction = HttpClientModule.fetch
	local Data = {
		method = "GET",
		analyticsKey = "build-preview-specs.get",
		retry = false,
		network = p2.network
	}
	local BaseUrl = p2.baseUrl
	
	if not BaseUrl then
		BaseUrl = getDefaultBaseUrl()
	end
	Data.url = BaseUrl .. "/build-internal-dashboard-api/v1/preview-specs"
	Data.decode = DecodePreviewSpecsModule
	local FetchResult = FetchFunction(Data)
	
	return HttpClientModule.asPromise(FetchResult)
end