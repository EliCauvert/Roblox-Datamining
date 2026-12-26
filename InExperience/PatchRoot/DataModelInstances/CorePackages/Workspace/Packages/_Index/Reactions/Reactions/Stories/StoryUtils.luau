-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local Reactions = script:FindFirstAncestor("Reactions")
local ConstantsModule = require(Reactions.Constants)
local _ = require(Reactions.Enums.ReactionType)
local _ = require(Reactions.Utils.applyReactionTrigger)

return {
	describeSelection = function(p1): string
		-- upvalues: ConstantsModule (copy)
		local List = {}
		
		for _, PossibleReaction in ConstantsModule.PossibleReactions do
			if p1[PossibleReaction] then
				table.insert(List, PossibleReaction)
			end
		end
		return if #List > 0 then table.concat(List, ", ") else "none"
	end,
	describeChange = function(p2): string
		local List = {}
		
		if p2.added then
			table.insert(List, `added {p2.added}`)
		end
		if p2.removed then
			table.insert(List, `removed {p2.removed}`)
		end
		return if #List > 0 then table.concat(List, ", ") else "none"
	end
}