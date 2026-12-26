-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local HttpService = game:GetService("HttpService")
local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.ShareLinkMetadataStoreTypes)

local function normalizeId(PlaceId) --[[ Line: 18 | Recovered 2 calls inlined by the compiler ]]
	return if PlaceId == nil then nil else tostring(PlaceId)
end

return function(LinkId, LinkType, p1)
	-- upvalues: HttpClientModule (copy), UrlBase (copy), HttpService (copy), normalizeId (copy)
	local p2 = p1 or {}
	local FetchResult = HttpClientModule.fetch({
		method = "POST",
		analyticsKey = "share-link-metadata.get",
		network = p2.network,
		url = (p2.baseUrl or UrlBase.APIS) .. "/sharelinks/v1/get-metadata",
		body = { linkId = LinkId, linkType = LinkType },
		decode = function(p3)
			-- upvalues: HttpService (upval), normalizeId (upval)
			if p3.data == nil then
				error("Share link metadata response is missing data")
			end
			local Data = HttpService:JSONDecode(p3.data)
			local UniverseId = Data.universeId
			local NormalizeIdResult = normalizeId(UniverseId)
			local PlaceId = Data.placeId
			
			return {
				universeId = NormalizeIdResult,
				placeId = normalizeId(PlaceId)
			}
		end
	})
	
	return HttpClientModule.asPromise(FetchResult)
end