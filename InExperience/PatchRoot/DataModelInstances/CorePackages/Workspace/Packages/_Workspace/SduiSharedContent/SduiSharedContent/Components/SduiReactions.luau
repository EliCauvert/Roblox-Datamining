-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.0ms ]]

local SduiSharedContent = script:FindFirstAncestor("SduiSharedContent")
local Parent = SduiSharedContent.Parent
local DataHydrationModule = require(Parent.DataHydration)
local FoundationModule = require(Parent.Foundation)
local ReactModule = require(Parent.React)
local ReactionsModule = require(Parent.Reactions)
local _ = require(SduiSharedContent.Stores.ContentReactionsStoreTypes)
local AddReactionButtonModule = require(SduiSharedContent.Components.AddReactionButton)
local UseOptimisticReactionsModule = require(SduiSharedContent.Components.useOptimisticReactions)
local GetLocalPlayerUserIdFunction = DataHydrationModule.DataHydrationUtils.getLocalPlayerUserId
local View = FoundationModule.View

local function findReaction(AvailableByTypeEntry, List)
	local ReactionType = AvailableByTypeEntry.reactionType
	local v1 = nil
	
	for _, Value in List do
		if Value.reactionType == ReactionType then
			if Value.hasUserAppliedReaction then
				return Value
			end
			v1 = v1 or Value
		end
	end
	return if v1 then v1 else {
		hasUserAppliedReaction = false,
		emoteId = AvailableByTypeEntry.emoteId,
		reactionType = ReactionType
	}
end

return function(p1)
	-- upvalues: GetLocalPlayerUserIdFunction (copy), UseOptimisticReactionsModule (copy), ReactModule (copy), ReactionsModule (copy), findReaction (copy), AddReactionButtonModule (copy), View (copy)
	local OnReactionActivated = p1.onReactionActivated
	local NoIsDisabled: boolean = OnReactionActivated ~= nil and (GetLocalPlayerUserIdFunction() ~= nil and not p1.isDisabled)
	local UseOptimisticReactionsModuleResult, UseOptimisticReactionsModuleResult2 = UseOptimisticReactionsModule(p1.id, p1.reactions, OnReactionActivated)
	local UseMemoResult = ReactModule.useMemo(function()
		-- upvalues: p1 (copy), ReactionsModule (upval)
		local ReactionTypes = {}
		local AvailableByType = {}
		
		for _, Value in p1.availableReactions or {} do
			local ReactionType = Value.reactionType
			
			if ReactionsModule.Constants.ReactionIconMappings[ReactionType] then
				AvailableByType[ReactionType] = Value
				table.insert(ReactionTypes, ReactionType)
			end
		end
		return {
			reactionTypes = ReactionTypes,
			availableByType = AvailableByType
		}
	end, { p1.availableReactions })
	local UseMemoResult1 = ReactModule.useMemo(function()
		-- upvalues: UseOptimisticReactionsModuleResult (copy)
		local T = {}
		
		for _, Value in UseOptimisticReactionsModuleResult do
			if Value.hasUserAppliedReaction then
				T[Value.reactionType] = true
			end
		end
		return T
	end, { UseOptimisticReactionsModuleResult })
	
	local function selectReaction(p2)
		-- upvalues: UseOptimisticReactionsModuleResult2 (copy), findReaction (upval), UseMemoResult (copy), UseOptimisticReactionsModuleResult (copy)
		UseOptimisticReactionsModuleResult2((findReaction(UseMemoResult.availableByType[p2], UseOptimisticReactionsModuleResult)))
	end
	
	local Elements = {}
	local LayoutOrder = 0
	local Enabled = false
	
	for _, Value in UseOptimisticReactionsModuleResult do
		if ReactionsModule.Constants.ReactionIconMappings[Value.reactionType] then
			local ReactionCount = if p1.areReactionCountsVisible then Value.reactionCount or 0 else nil
			LayoutOrder += 1
			Enabled = Enabled or ReactionCount ~= 0
			Elements[`Reaction_{Value.emoteId}`] = ReactModule.createElement(ReactionsModule.ReactionPill, {
				reactionType = Value.reactionType,
				count = ReactionCount,
				isSelected = Value.hasUserAppliedReaction,
				onActivated = if NoIsDisabled then function()
					-- upvalues: UseOptimisticReactionsModuleResult2 (copy), Value (copy)
					UseOptimisticReactionsModuleResult2(Value)
				end else nil,
				layoutOrder = LayoutOrder,
				testId = `reaction-{Value.emoteId}`
			})
		end
	end
	if NoIsDisabled and #UseMemoResult.reactionTypes > 0 then
		Elements.AddReaction = ReactModule.createElement(AddReactionButtonModule, {
			layoutOrder = 0,
			reactions = UseMemoResult.reactionTypes,
			selectedReactions = UseMemoResult1,
			onReactionSelected = selectReaction
		})
	elseif not Enabled then
		return nil
	end
	return ReactModule.createElement(View, {
		testId = "reactions",
		tag = "row wrap align-y-center gap-small size-full-0 auto-y",
		LayoutOrder = p1.layoutOrder
	}, Elements)
end