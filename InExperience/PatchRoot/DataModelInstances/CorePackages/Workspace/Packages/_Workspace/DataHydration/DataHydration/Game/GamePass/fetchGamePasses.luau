-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.8ms ]]

local HttpRequestModule = require(script:FindFirstAncestor("DataHydration").Parent.HttpRequest)
local _ = require(script.Parent.GamePassStoreTypes)
local GamePassUrlBuilderModule = require(script.Parent.GamePassUrlBuilder)
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
	end
})

return function(UniverseId)
	-- upvalues: GamePassUrlBuilderModule (copy), ConfigResult (copy)
	return ConfigResult(GamePassUrlBuilderModule.buildGamePassesUrl({ universeId = UniverseId }), "GET"):andThen(function(Result)
		-- upvalues: UniverseId (copy)
		return {
			universeId = UniverseId,
			gamePasses = Result.responseBody and Result.responseBody.gamePasses or {}
		}
	end)
end