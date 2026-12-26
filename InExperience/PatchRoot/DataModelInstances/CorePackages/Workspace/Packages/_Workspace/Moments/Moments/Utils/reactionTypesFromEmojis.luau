-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.2ms ]]

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommonModule = require(Parent.MomentsCommon)
local _ = require(Parent.MomentsTypes)
local FFlagMomentsFeedHeartReactionsModule = require(Moments.Flags.FFlagMomentsFeedHeartReactions)
local ReactionType = MomentsCommonModule.Enums.ReactionType
local MomentsUpdateReactionTrayOrder = game:DefineFastFlag("MomentsUpdateReactionTrayOrder", false)
local Map = {
	[ReactionType.ThumbsUp] = not FFlagMomentsFeedHeartReactionsModule,
	[ReactionType.Heart] = true,
	[ReactionType.LaughJoy] = true,
	[ReactionType.Wow] = true,
	[ReactionType.Cry] = true,
	[ReactionType.Fire] = true,
	[ReactionType.Skull] = true
}
local ThumbsUps = {
	ReactionType.ThumbsUp, ReactionType.Heart, ReactionType.LaughJoy,
	ReactionType.Wow, ReactionType.Cry, ReactionType.Fire, ReactionType.Skull
}
local ThumbsUps1 = ThumbsUps

if FFlagMomentsFeedHeartReactionsModule then
	local ThumbsUps2 = {}
	
	for _, ThumbsUp in ThumbsUps do
		if ThumbsUp ~= ReactionType.ThumbsUp then
			table.insert(ThumbsUps2, ThumbsUp)
		end
	end
	ThumbsUps1 = ThumbsUps2
end
local function normalizeEmojiName(Text: string): string --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
	local Replaced = string.gsub(string.lower(Text), "%-", "")
	
	return if Replaced == "crying" then "cry" else Replaced
end

return {
	reactionTypesFromEmojis = function(List)
		-- upvalues: Map (copy), MomentsUpdateReactionTrayOrder (copy), ThumbsUps1 (ref), FFlagMomentsFeedHeartReactionsModule (copy), ReactionType (copy), normalizeEmojiName (copy)
		local List1 = {}
		local T = {}
		
		for _, Value in List do
			local NormalizeEmojiNameResult: string = normalizeEmojiName(Value.name)
			
			if Map[NormalizeEmojiNameResult] then
				table.insert(List1, NormalizeEmojiNameResult)
				T[NormalizeEmojiNameResult] = true
			end
		end
		if MomentsUpdateReactionTrayOrder then
			List1 = {}
			
			for _, Value1 in ThumbsUps1 do
				if T[Value1] then
					table.insert(List1, Value1)
				end
			end
		elseif FFlagMomentsFeedHeartReactionsModule and T[ReactionType.Heart] and List1[1] ~= ReactionType.Heart then
			local Hearts = { ReactionType.Heart }
			
			for _, Value2 in List1 do
				if Value2 ~= ReactionType.Heart then
					table.insert(Hearts, Value2)
				end
			end
			List1 = Hearts
		end
		return if #List1 == 0 then ThumbsUps1 else List1
	end,
	PICKER_REACTION_ORDER = ThumbsUps1
}