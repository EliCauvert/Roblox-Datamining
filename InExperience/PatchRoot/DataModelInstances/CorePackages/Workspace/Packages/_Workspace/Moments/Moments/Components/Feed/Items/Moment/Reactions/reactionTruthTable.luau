-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.8ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local ReactionType = MomentsCommonModule.Enums.ReactionType
local Heart = if require(Moments.Flags.FFlagMomentsFeedHeartReactions) then ReactionType.Heart else ReactionType.ThumbsUp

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
			local p3 = p2 or Heart
			
			return if HasEffectReaction and p3 == EffectReaction then { action = "clear", reaction = nil, effectReaction = nil } else {
				action = "commit",
				reaction = p3,
				effectReaction = p3
			}
		end
	end,
	foldDisplayReactionCounts = function(List)
		-- upvalues: ReactionType (copy)
		local NewCount = 0
		local List1 = {}
		
		for _, Value in List do
			local Reaction = Value.reaction
			
			if (if Reaction == ReactionType.ThumbsUp then ReactionType.Heart else Reaction) == ReactionType.Heart then
				NewCount += Value.count
			else
				table.insert(List1, Value)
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