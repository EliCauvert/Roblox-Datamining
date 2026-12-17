local Parent = script:FindFirstAncestor("Moments").Parent
local _ = require(Parent.MomentsTypes)
local FFlagMomentsFeedHeartReactions = require(Parent.SharedFlags).FFlagMomentsFeedHeartReactions
local ReactionType = require(Parent.MomentsCommon).Enums.ReactionType
local Heart = if FFlagMomentsFeedHeartReactions then ReactionType.Heart else ReactionType.ThumbsUp

return {
	DEFAULT_REACTION = Heart,
	decide = function(EffectReaction, p1, p2)
		-- upvalues: Heart (copy)
		local HasEffectReaction = EffectReaction ~= nil
		
		if p1 == "tapButton" then
			return if HasEffectReaction then { action = "clear", reaction = nil, effectReaction = nil } else {
				action = "commit",
				reaction = Heart,
				effectReaction = Heart
			}
		elseif p1 == "doubleTap" then
			return if HasEffectReaction then {
				action = "none",
				reaction = nil,
				effectReaction = EffectReaction
			} else {
				action = "commit",
				reaction = Heart,
				effectReaction = Heart
			}
		else
			local P2 = p2 or Heart
			
			return if HasEffectReaction and P2 == EffectReaction then { action = "clear", reaction = nil, effectReaction = nil } else { action = "commit", reaction = P2, effectReaction = P2 }
		end
	end,
	foldDisplayReactionCounts = function(List)
		-- upvalues: ReactionType (copy)
		local NewCount = 0
		local List1 = {}
		
		for _, value in List do
			local Reaction = value.reaction
			
			if (if Reaction == ReactionType.ThumbsUp then ReactionType.Heart else Reaction) == ReactionType.Heart then
				NewCount += value.count
			else
				table.insert(List1, value)
			end
		end
		if NewCount > 0 then
			table.insert(List1, { reaction = ReactionType.Heart, count = NewCount })
		end
		table.sort(List1, function(A, B): boolean
			return if A.count == B.count then A.reaction < B.reaction else B.count < A.count
		end)
		
		return List1
	end,
	normalizeDisplayReaction = function(ThumbsUp)
		-- upvalues: ReactionType (copy)
		return if ThumbsUp == ReactionType.ThumbsUp then ReactionType.Heart else ThumbsUp
	end
}