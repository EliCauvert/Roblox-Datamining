-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpClientModule = require(Parent.HttpClient)
local _ = require(script.Parent.PinnedOutfitStoreTypes)

local function parsePinnedOutfitResponse(p1)
	if typeof(p1) ~= "table" then
		error("PinnedOutfit: the pinned outfit response isn't an object")
	end
	local PinnedOutfit = p1.pinned_outfit
	
	if PinnedOutfit == nil then
		return { outfitId = nil }
	end
	local OutfitModel = if typeof(PinnedOutfit) == "table" then PinnedOutfit.outfitModel else nil
	local Id = if typeof(OutfitModel) == "table" then OutfitModel.id else nil
	
	if Id == nil or Id == "" then
		error("PinnedOutfit: the pinned outfit response has no outfit id")
	end
	return { outfitId = tostring(Id) }
end

return function(p1, p2)
	-- upvalues: HttpModule (copy), HttpClientModule (copy), parsePinnedOutfitResponse (copy)
	local p3 = p2 or {}
	local FetchResult = HttpClientModule.fetch({
		method = "GET",
		analyticsKey = "avatar.pinned-outfit.get",
		network = p3.network,
		url = `{string.gsub(p3.baseUrl or HttpModule.Url.AVATAR_URL, "/$", "")}/v4/outfits/pinned-outfit?universeId={p1}`,
		decode = parsePinnedOutfitResponse
	})
	
	return HttpClientModule.asPromise(FetchResult)
end