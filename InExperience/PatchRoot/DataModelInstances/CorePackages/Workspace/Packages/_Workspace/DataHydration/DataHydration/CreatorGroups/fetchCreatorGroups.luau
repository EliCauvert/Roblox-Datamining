-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local _ = require(script.Parent.CreatorGroupsStoreTypes)
local FetchFunction = HttpClientModule.fetch
local AsPromiseFunction = HttpClientModule.asPromise

return function(p1, p2)
	-- upvalues: UrlBase (copy), FetchFunction (copy), AsPromiseFunction (copy)
	local p3 = p2 or {}
	
	return AsPromiseFunction((FetchFunction({
		method = "GET",
		analyticsKey = "creator-home.groups",
		network = p3.network,
		url = ("%s/creator-home-api/v1/groups?surface=%s"):format(p3.baseUrl or UrlBase.APIS, p1),
		decode = function(p4)
			return p4
		end
	})))
end