-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local Url = require(Parent.Http).Url
local _ = require(script.Parent.PlaceDetailsStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

local function placeDetailsUrl(p1, List): string
	return ("%sv1/games/multiget-place-details?placeIds=%s"):format(p1, table.concat(List, "&placeIds="))
end

return function(List, p1)
	-- upvalues: FetchFunction (copy), Url (copy), AsPromiseFunction (copy)
	local p2 = p1 or {}
	
	return AsPromiseFunction((FetchFunction({
		method = "GET",
		analyticsKey = "place-details.multiget",
		legacy = true,
		network = p2.network,
		url = ("%sv1/games/multiget-place-details?placeIds=%s"):format(p2.baseUrl or Url.GAME_URL, table.concat(List, "&placeIds=")),
		decode = function(p3)
			return p3
		end
	})))
end