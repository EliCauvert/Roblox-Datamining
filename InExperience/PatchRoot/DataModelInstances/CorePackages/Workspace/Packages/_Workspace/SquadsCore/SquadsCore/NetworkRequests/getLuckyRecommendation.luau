-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.6ms ]]

local HttpService = game:GetService("HttpService")
local SquadsCore = script:FindFirstAncestor("SquadsCore")
local UrlBuilderModule = require(SquadsCore.Parent.UrlBuilder)
local LoggerModule = require(SquadsCore.Logger)
local SerializeTableModule = require(SquadsCore.Utils.serializeTable)
local SquadLuckyRecommendationErrorModule = require(SquadsCore.Enums.SquadLuckyRecommendationError)
local _ = require(SquadsCore.Types)
local UrlBuilder = UrlBuilderModule.UrlBuilder
local UrlBase = UrlBuilderModule.UrlBase

return function(PickRequestId, Callback, Callback1)
	-- upvalues: UrlBuilder (copy), UrlBase (copy), HttpService (copy), LoggerModule (copy), SerializeTableModule (copy), SquadLuckyRecommendationErrorModule (copy)
	local RequestInternalResult = HttpService:RequestInternal({
		Method = "GET",
		Headers = {
			["Content-Type"] = "application/json",
			Accept = "application/json"
		},
		Url = UrlBuilder.new({
			path = "group-up/v1/get-lucky-recommendation",
			base = UrlBase.APIS,
			query = { pickRequestId = PickRequestId }
		})()
	})
	local Flag = false
	RequestInternalResult:Start(function(_, p1)
		-- upvalues: Flag (ref), HttpService (upval), LoggerModule (upval), SerializeTableModule (upval), Callback1 (copy), SquadLuckyRecommendationErrorModule (upval), Callback (copy)
		if Flag then return end
		if p1 == nil or p1.StatusCode ~= 200 then
			local StatusCode = if p1 == nil then nil else p1.StatusCode
			
			if Callback1 then
				Callback1(if StatusCode == 404 then SquadLuckyRecommendationErrorModule.NoRecommendations else SquadLuckyRecommendationErrorModule.Failed)
			end
			LoggerModule:error("Error getting lucky recommendation: {}", if p1 == nil then "request aborted" else p1.StatusMessage)
		else
			local Recommendations = HttpService:JSONDecode(p1.Body).recommendations
			local Recommendation = if Recommendations then Recommendations[1] else nil
			LoggerModule:debug("Response: {}", SerializeTableModule(p1.Body))
			
			if Recommendation == nil then
				if Callback1 then
					Callback1(SquadLuckyRecommendationErrorModule.NoRecommendations)
				end
			elseif Callback then
				Callback({
					universeId = Recommendation.universeId,
					rootPlaceId = Recommendation.rootPlaceId,
					universeName = Recommendation.universeName
				})
			end
		end
	end)
	
	return function()
		-- upvalues: Flag (ref), RequestInternalResult (copy)
		Flag = true
		RequestInternalResult:Cancel()
	end
end