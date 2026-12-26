-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local ReactionType = require(script:FindFirstAncestor("AppChat").Parent.Reactions).Enums.ReactionType

return {
	PICKER_REACTION_ORDER = {
		ReactionType.ThumbsUp, ReactionType.Heart, ReactionType.LaughJoy,
		ReactionType.Wow, ReactionType.Cry, ReactionType.Fire, ReactionType.Skull
	}
}