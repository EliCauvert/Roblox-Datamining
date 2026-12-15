local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local _ = require(Parent.MomentsTypes)
local FFlagMomentsFeedHeartReactionsModule = require(Moments.Flags.FFlagMomentsFeedHeartReactions)
local ReactionType = require(Parent.MomentsCommon).Enums.ReactionType
local MomentsUpdateReactionTrayOrder = game:DefineFastFlag("MomentsUpdateReactionTrayOrder", false)
local config = {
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
	local List = {}
	
	for _, thumbsUp in ThumbsUps do
		if thumbsUp ~= ReactionType.ThumbsUp then
			table.insert(List, thumbsUp)
		end
	end
	ThumbsUps1 = List
end
local function _(Text: string): string
	local Replaced = string.gsub(string.lower(Text), "%-", "")
	
	return if Replaced == "crying" then "cry" else Replaced
end

return {
	reactionTypesFromEmojis = function(List)
		-- upvalues: config (copy), MomentsUpdateReactionTrayOrder (copy), ThumbsUps1 (ref), FFlagMomentsFeedHeartReactionsModule (copy), ReactionType (copy)
		local List1 = {}
		local t = {}
		
		for _, value in List do
			local Replaced = string.gsub(string.lower(value.name), "%-", "")
			local Cry: string = if Replaced == "crying" then "cry" else Replaced
			
			if config[Cry] then
				table.insert(List1, Cry)
				t[Cry] = true
			end
		end
		if MomentsUpdateReactionTrayOrder then
			List1 = {}
			
			for _, value1 in ThumbsUps1 do
				if t[value1] then
					table.insert(List1, value1)
				end
			end
		elseif FFlagMomentsFeedHeartReactionsModule and t[ReactionType.Heart] and List1[1] ~= ReactionType.Heart then
			local Hearts = { ReactionType.Heart }
			
			for _, value2 in List1 do
				if value2 ~= ReactionType.Heart then
					table.insert(Hearts, value2)
				end
			end
			List1 = Hearts
		end
		return if #List1 == 0 then ThumbsUps1 else List1
	end,
	PICKER_REACTION_ORDER = ThumbsUps1
}