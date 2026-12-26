-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.3ms ]]

local Reactions = script:FindFirstAncestor("Reactions")
local ReactionTriggerModule = require(Reactions.Enums.ReactionTrigger)
local ThumbsUp = require(Reactions.Enums.ReactionType).ThumbsUp
local ReactionTriggerDefaultReaction = game:DefineFastFlag("ReactionTriggerDefaultReaction", false)

local function getSoleReaction(List)
	for i, Value in List do
		if Value then
			return i
		end
	end
	return nil
end

return function(State, ButtonTap, p1, p2)
	-- upvalues: ReactionTriggerDefaultReaction (copy), ThumbsUp (copy), ReactionTriggerModule (copy)
	local IsAllowMultiple: boolean = p2 ~= nil and p2.allowMultiple == true
	local DefaultReaction = if ReactionTriggerDefaultReaction and p2 ~= nil and p2.defaultReaction ~= nil then p2.defaultReaction else ThumbsUp
	local Removed = nil
	
	if IsAllowMultiple then
		Removed = nil
	else
		Removed = nil
		
		for i, SelectedReaction in State.selectedReactions do
			if SelectedReaction then
				Removed = i
				break
			end
		end
	end
	local p3 = (if ButtonTap == ReactionTriggerModule.PickerSelect then p1 else ButtonTap == ReactionTriggerModule.ButtonTap and p1 or Removed) or DefaultReaction
	local IsSelectedReaction = State.selectedReactions[p3] == true
	
	if IsSelectedReaction and ButtonTap == ReactionTriggerModule.DoubleTap then
		return {
			added = nil,
			removed = nil,
			state = State,
			celebratedReaction = p3
		}
	end
	local Copy = if IsAllowMultiple then table.clone(State.selectedReactions) else {}
	local Copy1 = table.clone(State.reactionCounts)
	
	local function decrement(Key) --[[ Line: 91 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Copy1 (copy)
		local A = (Copy1[Key] or 0) - 1
		
		if A > 0 then
			Copy1[Key] = A
		else
			Copy1[Key] = nil
		end
	end
	
	if IsSelectedReaction then
		Copy[p3] = nil
		decrement(p3)
		return {
			added = nil,
			celebratedReaction = nil,
			state = { selectedReactions = Copy, reactionCounts = Copy1 },
			removed = p3
		}
	else
		if Removed ~= nil then
			decrement(Removed)
		end
		Copy[p3] = true
		Copy1[p3] = (Copy1[p3] or 0) + 1
		
		return {
			state = { selectedReactions = Copy, reactionCounts = Copy1 },
			added = p3,
			removed = Removed,
			celebratedReaction = p3
		}
	end
end