-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local Parent = script:FindFirstAncestor("Achievements").Parent
local PromiseModule = require(Parent.Promise)
local DashModule = require(Parent.Dash)
local MakeOmniRecommendationsRequestFunction = require(Parent.GraphQlShared).MakeOmniRecommendationsRequest

return function(p1, _)
	-- upvalues: MakeOmniRecommendationsRequestFunction (copy), PromiseModule (copy), DashModule (copy)
	return MakeOmniRecommendationsRequestFunction(p1, "Home", "0", nil, nil, nil, { (tostring(100000003)) }):andThen(function(Result)
		-- upvalues: PromiseModule (upval), DashModule (upval)
		if Result.responseBody == nil then
			return PromiseModule.reject("Response has no body.")
		end
		local Sorts = Result.responseBody.sorts
		
		if not Sorts then
			return PromiseModule.reject("Response has no sorts.")
		end
		local T = {}
		
		for _, Sort in pairs(Sorts) do
			if Sort.topicId == 100000003 then
				local RecommendationList = Sort.recommendationList
				
				if not RecommendationList then
					return PromiseModule.reject("No recommendation list found in sorts.")
				end
				T = RecommendationList
				break
			end
		end
		local CountT = #T
		
		if not DashModule.find(T, function(p2): boolean
			return p2.contentId == game.GameId
		end) then
			CountT += 1
		end
		return PromiseModule.resolve(CountT)
	end)
end