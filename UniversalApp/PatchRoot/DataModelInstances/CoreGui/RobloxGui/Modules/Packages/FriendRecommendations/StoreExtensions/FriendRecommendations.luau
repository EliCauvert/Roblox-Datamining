local FriendRecommendations = script:FindFirstAncestor("FriendRecommendations")
local _ = FriendRecommendations.Parent
local RecommendationTypeModule = require(FriendRecommendations.RecommendationType)

return {
	create = function(_)
		-- upvalues: RecommendationTypeModule (copy)
		return {
			api = function(p1)
				-- upvalues: RecommendationTypeModule (upval)
				local t = {}
				
				return {
					getFriendRecommendation = function(p2)
						-- upvalues: p1 (copy), RecommendationTypeModule (upval)
						local GetResult = p1.get(p2)
						
						return {
							data = function(p3)
								-- upvalues: GetResult (copy), RecommendationTypeModule (upval)
								local DataResult = GetResult.data(p3)
								
								return if DataResult and DataResult.recommendationType ~= RecommendationTypeModule.Invalid then DataResult else nil
							end,
							status = GetResult.status
						}
					end,
					replaceFriendRecommendations = function(List)
						-- upvalues: t (ref), p1 (copy), RecommendationTypeModule (upval)
						for i in t do
							if List[i] == nil then
								p1.replaceMany({
									[i] = { recommendationType = RecommendationTypeModule.Invalid }
								})
							end
						end
						p1.replaceMany(List)
						t = {}
						
						for i1 in List do
							t[i1] = true
						end
					end
				}
			end
		}
	end
}