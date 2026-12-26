-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)

local function decodeNothing()
	return nil
end

return function(UniverseId, OutfitId, p1)
	-- upvalues: HttpModule (copy), HttpClientModule (copy), decodeNothing (copy)
	local p2 = p1 or {}
	local FetchResult = HttpClientModule.fetch({
		method = "DELETE",
		analyticsKey = "avatar.pinned-outfit.unpin",
		network = p2.network,
		url = `{string.gsub(p2.baseUrl or HttpModule.Url.AVATAR_URL, "/$", "")}/v4/outfits/pin`,
		body = { universeId = UniverseId, outfitId = OutfitId },
		decode = decodeNothing
	})
	
	return HttpClientModule.asPromise(FetchResult)
end