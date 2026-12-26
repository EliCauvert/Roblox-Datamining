-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpRequestModule = require(Parent.HttpRequest)
local HttpService = game:GetService("HttpService")
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = HttpModule.Url

return function(UniverseId, p1)
	-- upvalues: UrlBuilder (copy), Url (copy), HttpRequestModule (copy), HttpService (copy)
	local v1 = UrlBuilder.new({
		path = "v1/games/{universeId}/user-votes",
		base = Url.GAME_URL
	})({ universeId = UniverseId })
	
	return HttpRequestModule.config({
		requestFunction = function(p2, p3, p4)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.RequestInternal(p2, p3, p4)
		end
	})(v1, "PATCH", {
		postBody = HttpService:JSONEncode({ vote = if p1 == nil then "null" else p1 })
	})
end