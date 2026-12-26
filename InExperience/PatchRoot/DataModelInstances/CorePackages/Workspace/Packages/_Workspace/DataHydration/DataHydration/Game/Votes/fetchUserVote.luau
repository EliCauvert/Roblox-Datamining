-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpModule = require(Parent.Http)
local HttpRequestModule = require(Parent.HttpRequest)
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = HttpModule.Url

return function(UniverseId)
	-- upvalues: UrlBuilder (copy), Url (copy), HttpRequestModule (copy)
	local v1 = UrlBuilder.new({
		path = "v1/games/{universeId}/votes/user",
		base = Url.GAME_URL
	})({ universeId = UniverseId })
	
	return HttpRequestModule.config({
		requestFunction = function(p1, p2, p3)
			-- upvalues: HttpRequestModule (upval)
			return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
		end
	})(v1, "GET")
end