-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.6ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local MomentsTypesModule = require(DataHydration.Parent.MomentsTypes)
local _ = require(DataHydration.Moments.MomentsStoreTypes)
local HardcodedMomentsEmojisModule = require(DataHydration.Moments.Util.hardcodedMomentsEmojis)
local ResolveEmoteIdModule = require(DataHydration.Moments.Util.resolveEmoteId)
local ResolveMomentsEmojiCatalogModule = require(DataHydration.Moments.Util.resolveMomentsEmojiCatalog)
local FFlagMomentsEmojiSetsApiModule = require(DataHydration.Moments.FFlagMomentsEmojiSetsApi)
local ReactionType = MomentsTypesModule.Enums.ReactionType
local T = {}

for _, Value in ReactionType do
	T[Value] = true
end
local function isValidReactionType(p1): boolean --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: T (copy), ResolveEmoteIdModule (copy)
	return T[p1] == true or T[ResolveEmoteIdModule.normalizeName(p1)] == true
end

local function asReactionType(Name) --[[ Line: 37 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: ResolveEmoteIdModule (copy), T (copy)
	local NormalizeNameResult = ResolveEmoteIdModule.normalizeName(Name)
	
	return if T[NormalizeNameResult] then NormalizeNameResult else nil
end

local function convertReactionCountsArray(ReactionCounts, p1)
	-- upvalues: ResolveEmoteIdModule (copy), T (copy), asReactionType (copy)
	local T1 = {}
	local Flag = false
	local UserReaction = nil
	
	for _, ReactionCount in ReactionCounts do
		if type(ReactionCount) == "table" then
			local Count: number = ReactionCount.count
			
			if type(Count) ~= "number" or Count <= 0 then continue end
			local v1 = nil
			
			if type(ReactionCount.name) == "string" then
				v1 = asReactionType(ReactionCount.name)
			end
			if v1 == nil then
				local EmoteId = ReactionCount.emote_id or ReactionCount.emoteId
				
				if type(EmoteId) == "string" then
					local ReactionTypeForEmoteIdResult = ResolveEmoteIdModule.reactionTypeForEmoteId(p1, EmoteId)
					
					if ReactionTypeForEmoteIdResult ~= nil then
						v1 = asReactionType(ReactionTypeForEmoteIdResult)
					end
				end
			end
			if v1 ~= nil then
				T1[v1] = Count
				Flag = true
				local HasUserReacted = ReactionCount.has_user_reacted
				
				if HasUserReacted == nil then
					HasUserReacted = ReactionCount.hasUserReacted
				end
				if HasUserReacted == true then
					UserReaction = v1
				end
			end
		end
	end
	if UserReaction ~= nil then
		T1.userReaction = UserReaction
		Flag = true
	end
	return if Flag then T1 else nil
end

local function convertLegacyApiReactions(p2)
	-- upvalues: FFlagMomentsEmojiSetsApiModule (copy), T (copy), ResolveEmoteIdModule (copy), asReactionType (copy), isValidReactionType (copy)
	local T1 = {}
	local Flag = false
	local Counts = p2.counts
	
	if type(Counts) == "table" then
		for i, Count in Counts do
			if type(i) == "string" and type(Count) == "number" and Count > 0 then
				if FFlagMomentsEmojiSetsApiModule then
					if isValidReactionType(i) then
						local AsReactionTypeResult = asReactionType(i)
						
						if AsReactionTypeResult ~= nil then
							T1[AsReactionTypeResult] = Count
							Flag = true
						end
					end
				elseif T[i] then
					T1[i] = Count
					Flag = true
				end
			end
		end
	end
	local UserReaction = p2.userReaction or p2.viewerReaction
	
	if type(UserReaction) == "string" then
		if FFlagMomentsEmojiSetsApiModule then
			local AsReactionTypeResult = asReactionType(UserReaction)
			
			if AsReactionTypeResult ~= nil then
				T1.userReaction = AsReactionTypeResult
				Flag = true
			end
		elseif T[UserReaction] then
			T1.userReaction = UserReaction
			Flag = true
		end
	end
	return if Flag then T1 else nil
end

local function convertApiReactions(Reactions, Emojis) --[[ Line: 151 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: FFlagMomentsEmojiSetsApiModule (copy), convertReactionCountsArray (copy), convertLegacyApiReactions (copy)
	if type(Reactions) ~= "table" then
		return nil
	end
	if FFlagMomentsEmojiSetsApiModule then
		local ReactionCounts = Reactions.reaction_counts or Reactions.reactionCounts
		
		if type(ReactionCounts) == "table" then
			local ConvertReactionCountsArrayResult = convertReactionCountsArray(ReactionCounts, Emojis)
			
			if ConvertReactionCountsArrayResult ~= nil then
				return ConvertReactionCountsArrayResult
			end
		end
	end
	return (convertLegacyApiReactions(Reactions))
end

return function(List)
	-- upvalues: FFlagMomentsEmojiSetsApiModule (copy), ResolveMomentsEmojiCatalogModule (copy), HardcodedMomentsEmojisModule (copy), convertReactionCountsArray (copy), convertLegacyApiReactions (copy), convertApiReactions (copy)
	local T = {}
	local Emojis = if FFlagMomentsEmojiSetsApiModule then ResolveMomentsEmojiCatalogModule.resolveMomentsEmojiCatalog(nil).emojis else HardcodedMomentsEmojisModule
	
	if List == nil then
		return T
	end
	for _, Value in List do
		local EntityId = Value.entityId or Value.id
		
		if EntityId ~= nil then
			local Reactions = Value.reactions
			local ConvertApiReactionsResult = convertApiReactions(Reactions, Emojis)
			if ConvertApiReactionsResult ~= nil then
				T[EntityId] = ConvertApiReactionsResult
			end
		end
	end
	return T
end