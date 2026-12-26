-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.PlaceMediaStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function mediaUrl(p1, p2): string
	return ("%s/v1/places/%d/media"):format(p1, p2)
end

return {
	fetchMedia = function(p1, p2)
		-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
		local p3 = p2 or {}
		
		return AsPromiseFunction((FetchFunction({
			method = "GET",
			analyticsKey = "place-media.get",
			legacy = true,
			network = p3.network,
			url = ("%s/v1/places/%d/media"):format(p3.baseUrl or UrlBase.new("develop"), p1),
			decode = function(p4)
				return p4
			end
		})))
	end
}