local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)

local function decodeNothing()
	return nil
end

return function(UniverseId, OutfitId, p1)
	-- upvalues: HttpModule (copy), HttpClientModule (copy), decodeNothing (copy)
	local P2 = p1 or {}
	
	return HttpClientModule.asPromise((HttpClientModule.fetch({
		method = "DELETE",
		analyticsKey = "avatar.pinned-outfit.unpin",
		network = P2.network,
		url = `{string.gsub(P2.baseUrl or HttpModule.Url.AVATAR_URL, "/$", "")}/v4/outfits/pin`,
		body = { universeId = UniverseId, outfitId = OutfitId },
		decode = decodeNothing
	})))
end