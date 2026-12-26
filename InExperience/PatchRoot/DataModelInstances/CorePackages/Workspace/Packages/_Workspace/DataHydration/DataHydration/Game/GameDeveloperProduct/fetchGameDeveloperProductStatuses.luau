-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local HttpRequestModule = require(script:FindFirstAncestor("DataHydration").Parent.HttpRequest)
local GameDeveloperProductUrlBuilderModule = require(script.Parent.GameDeveloperProductUrlBuilder)
local ConfigResult = HttpRequestModule.config({
	requestFunction = function(p1, p2, p3)
		-- upvalues: HttpRequestModule (copy)
		return HttpRequestModule.requestFunctions.HttpRbxApi(p1, p2, p3)
	end
})

local function parseStatusCounts(ResponseBody)
	local T = {}
	
	if typeof(ResponseBody) ~= "table" then
		return T
	end
	for _, Value in ipairs(ResponseBody) do
		if typeof(Value) == "table" and Value.actionArgs and Value.receipt then
			for _, ActionArg in ipairs(Value.actionArgs) do
				if ActionArg.Key == "productId" and ActionArg.Value then
					T[tostring(ActionArg.Value)] = (T[tostring(ActionArg.Value)] or 0) + 1
				end
			end
		end
	end
	return T
end

return {
	fetch = function(PlayerId, PlaceId)
		-- upvalues: GameDeveloperProductUrlBuilderModule (copy), ConfigResult (copy), parseStatusCounts (copy)
		return ConfigResult(GameDeveloperProductUrlBuilderModule.buildStatusesUrl({ playerId = PlayerId, placeId = PlaceId }), "GET"):andThen(function(Result)
			-- upvalues: PlayerId (copy), PlaceId (copy), parseStatusCounts (upval)
			return {
				playerId = PlayerId,
				placeId = PlaceId,
				counts = parseStatusCounts(Result and Result.responseBody)
			}
		end)
	end,
	_parseStatusCounts = parseStatusCounts
}