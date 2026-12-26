-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 5.5ms ]]

local DataHydrationModule = require(script:FindFirstAncestor("SduiSharedContent").Parent.DataHydration)
local _ = require(script.Parent.ContentReactionsStoreTypes)

local function areReactionsEqual(p1, p2): boolean
	return p1.emoteId == p2.emoteId and (p1.reactionType == p2.reactionType and p1.reactionCount == p2.reactionCount) and p1.hasUserAppliedReaction == p2.hasUserAppliedReaction
end

local function areReactionListsEqual(ServerReactions, ServerReactions1): boolean
	if #ServerReactions ~= #ServerReactions1 then
		return false
	end
	for i, ServerReaction in ServerReactions do
		local ServerReaction1 = ServerReactions1[i]
		
		if ServerReaction.emoteId ~= ServerReaction1.emoteId or (ServerReaction.reactionType ~= ServerReaction1.reactionType or (ServerReaction.reactionCount ~= ServerReaction1.reactionCount or ServerReaction.hasUserAppliedReaction ~= ServerReaction1.hasUserAppliedReaction)) then
			return false
		end
	end
	return true
end

local function isSettledOnServer(List, p1): boolean
	for _, Value in List do
		if Value.emoteId == p1.emoteId then
			return Value.hasUserAppliedReaction == p1.hasUserAppliedReaction
		end
	end
	return not p1.hasUserAppliedReaction
end

local function reconcile(DataResult, ServerReactions)
	-- upvalues: areReactionListsEqual (copy)
	if DataResult == nil then
		return { serverReactions = ServerReactions, emotes = {} }
	end
	if areReactionListsEqual(DataResult.serverReactions, ServerReactions) then
		return DataResult
	end
	local Emotes = {}
	
	for i, Emote in DataResult.emotes do
		if Emote.isPending then
			Emotes[i] = {
				restore = nil,
				isPending = true,
				reaction = Emote.reaction,
				addedAt = Emote.addedAt
			}
		end
	end
	return { serverReactions = ServerReactions, emotes = Emotes }
end

local function resolve(p2)
	local Reactions = {}
	local T = {}
	
	for _, ServerReaction in p2.serverReactions do
		T[ServerReaction.emoteId] = true
		local Emote = p2.emotes[ServerReaction.emoteId]
		table.insert(Reactions, if Emote then Emote.reaction else ServerReaction)
	end
	local List = {}
	
	for i, Emote in p2.emotes do
		if not T[i] and Emote.reaction.hasUserAppliedReaction then
			table.insert(List, Emote)
		end
	end
	table.sort(List, function(A, B): boolean
		return A.addedAt < B.addedAt
	end)
	
	for _, Value in List do
		table.insert(Reactions, Value.reaction)
	end
	return Reactions
end

local function getNextAddedAt(List): number
	local Largest = 1
	
	for _, Value in List do
		Largest = math.max(Largest, Value.addedAt + 1)
	end
	return Largest
end

local function applyReaction(p3, Restore, Reaction)
	local EmoteId = Reaction.emoteId
	local Emote = p3.emotes[EmoteId]
	local Copy = table.clone(p3.emotes)
	local Data = { isPending = true, reaction = Reaction, restore = Restore }
	local AddedAt = nil
	
	if Emote then
		AddedAt = Emote.addedAt
	else
		AddedAt = 1
		
		for _, Emote1 in p3.emotes do
			AddedAt = math.max(AddedAt, Emote1.addedAt + 1)
		end
	end
	Data.addedAt = AddedAt
	Copy[EmoteId] = Data
	
	return { serverReactions = p3.serverReactions, emotes = Copy }
end

local function settleReaction(DataResult, Key, p4)
	local Emote = DataResult.emotes[Key]
	
	if Emote == nil or not Emote.isPending then
		return DataResult
	end
	local Reaction = if p4 then Emote.reaction else Emote.restore
	local Copy = nil
	
	if p4 and Emote.restore == nil then
		local Reaction1 = Emote.reaction
		local IsHasUserAppliedReactionMatch = nil
		
		for _, ServerReaction in DataResult.serverReactions do
			if ServerReaction.emoteId == Reaction1.emoteId then
				IsHasUserAppliedReactionMatch = ServerReaction.hasUserAppliedReaction == Reaction1.hasUserAppliedReaction
				if IsHasUserAppliedReactionMatch then
					Reaction = nil
				end
				Copy = table.clone(DataResult.emotes)
				
				if Reaction then
					Copy[Key] = {
						restore = nil,
						isPending = false,
						reaction = Reaction,
						addedAt = Emote.addedAt
					}
				else
					Copy[Key] = nil
				end
				return {
					serverReactions = DataResult.serverReactions,
					emotes = Copy
				}
			end
		end
		IsHasUserAppliedReactionMatch = not Reaction1.hasUserAppliedReaction
		if IsHasUserAppliedReactionMatch then
			Reaction = nil
		end
	end
	Copy = table.clone(DataResult.emotes)
	
	if Reaction then
		Copy[Key] = {
			restore = nil,
			isPending = false,
			reaction = Reaction,
			addedAt = Emote.addedAt
		}
	else
		Copy[Key] = nil
	end
	return {
		serverReactions = DataResult.serverReactions,
		emotes = Copy
	}
end

return function()
	-- upvalues: DataHydrationModule (copy), resolve (copy), reconcile (copy), settleReaction (copy), applyReaction (copy)
	local DataCache = DataHydrationModule.createDataCache()
	
	local function getStoredReactions(p5)
		-- upvalues: DataCache (copy)
		return DataCache.getItem(p5).data(false)
	end
	
	local function settle(p5, EmoteId, p6) --[[ Line: 177 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: DataCache (copy), settleReaction (upval)
		local DataResult = DataCache.getItem(p5).data(false)
		
		if DataResult then
			DataCache.replaceItem(p5, (settleReaction(DataResult, EmoteId, p6)))
		end
	end
	
	return {
		getContentReactions = function(p5)
			-- upvalues: DataCache (copy)
			return (DataCache.getItem(p5))
		end,
		getReactions = function(p5, ServerReactions)
			-- upvalues: DataCache (copy), resolve (upval), reconcile (upval)
			local DataResult = DataCache.getItem(p5).data(false)
			
			return if DataResult == nil then ServerReactions else resolve((reconcile(DataResult, ServerReactions)))
		end,
		isReactionPending = function(p5, p6)
			-- upvalues: DataCache (copy)
			local DataResult = DataCache.getItem(p5).data(false)
			local Emote = if DataResult then DataResult.emotes[p6] else nil
			
			return Emote ~= nil and Emote.isPending
		end,
		reconcileReactions = function(p5, ServerReactions)
			-- upvalues: DataCache (copy), reconcile (upval)
			local DataResult = DataCache.getItem(p5).data(false)
			
			if DataResult then
				local ReconcileResult = reconcile(DataResult, ServerReactions)
				
				if ReconcileResult ~= DataResult then
					DataCache.replaceItem(p5, ReconcileResult)
				end
			end
		end,
		updateReaction = function(p5, ServerReactions, Restore, Reaction, Promise)
			-- upvalues: DataCache (copy), applyReaction (upval), reconcile (upval), settleReaction (upval), settle (copy)
			local EmoteId = Reaction.emoteId
			DataCache.replaceItem(p5, (applyReaction(reconcile(DataCache.getItem(p5).data(false), ServerReactions), Restore, Reaction)))
			Promise:andThen(function()
				-- upvalues: p5 (copy), EmoteId (copy), DataCache (upval), settleReaction (upval), settle (upval)
				settle(p5, EmoteId, true)
			end, function()
				-- upvalues: p5 (copy), EmoteId (copy), DataCache (upval), settleReaction (upval), settle (upval)
				settle(p5, EmoteId, false)
			end)
		end,
		clear = DataCache.clear,
		dispose = DataCache.dispose
	}
end