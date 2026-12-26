-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local Reactions = script:FindFirstAncestor("Reactions")
local ConstantsModule = require(Reactions.Constants)
local _ = require(Reactions.Enums.ReactionType)

return function(p1, p2: number)
	-- upvalues: ConstantsModule (copy)
	local List = {}
	local TotalCount = 0
	
	for DisplayOrder, PossibleReaction in ConstantsModule.PossibleReactions do
		local Count = p1[PossibleReaction] or 0
		
		if Count > 0 then
			table.insert(List, {
				reactionType = PossibleReaction,
				count = Count,
				displayOrder = DisplayOrder
			})
			TotalCount += Count
		end
	end
	table.sort(List, function(A, B): boolean
		return if A.count == B.count then A.displayOrder < B.displayOrder else B.count < A.count
	end)
	local Reactions = {}
	
	for i = 1, math.min(p2, #List) do
		Reactions[i] = List[i].reactionType
	end
	return { reactions = Reactions, totalCount = TotalCount }
end