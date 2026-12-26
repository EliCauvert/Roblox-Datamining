-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Reactions = script:FindFirstAncestor("Reactions")
local ConstantsModule = require(Reactions.Constants)
local Data = { crying = require(Reactions.Enums.ReactionType).Cry }

for _, PossibleReaction in ConstantsModule.PossibleReactions do
	Data[PossibleReaction] = PossibleReaction
end
return function(Text: string)
	-- upvalues: Data (copy)
	return Data[string.gsub(string.lower(Text), "%-", "")]
end