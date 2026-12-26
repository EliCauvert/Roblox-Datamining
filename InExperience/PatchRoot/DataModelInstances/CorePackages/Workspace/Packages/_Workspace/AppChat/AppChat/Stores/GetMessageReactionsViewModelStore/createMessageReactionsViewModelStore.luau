-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.1ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local _ = require(Parent.AppChatNetworking)
local DashModule = require(Parent.Dash)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local _ = require(Parent.Reactions)
local SignalsModule = require(Parent.Signals)
local GetEmojiSetsStoreModule = require(AppChat.Stores.GetEmojiSetsStore)
local ApplyPendingReactionModule = require(script.Parent.applyPendingReaction)
local _ = require(script.Parent.Parent.GetMessageReactionsStore.createMessageReactionsStore)
local T = {}
local T1 = {}

local function areReactorsEqual(p1, p2)
	-- upvalues: T1 (copy), DashModule (copy)
	local Reactors = if p1.reactions_page then p1.reactions_page.reactors else T1
	local Reactors1 = if p2.reactions_page then p2.reactions_page.reactors else T1
	
	return #Reactors == #Reactors1 and DashModule.all(Reactors, function(p3, p4): boolean
		-- upvalues: Reactors1 (copy)
		local Reactor = Reactors1[p4]
		
		return p3.user_id == Reactor.user_id and p3.reacted_at == Reactor.reacted_at
	end)
end

local function areReactionListsEqual(p1, p2)
	-- upvalues: DashModule (copy), areReactorsEqual (copy)
	return #p1 == #p2 and DashModule.all(p1, function(p3, p4)
		-- upvalues: p2 (copy), areReactorsEqual (upval)
		local v1 = p2[p4]
		
		return p3.emote_id == v1.emote_id and (p3.count == v1.count and p3.has_user_reacted == v1.has_user_reacted) and areReactorsEqual(p3, v1)
	end)
end

return function(p1)
	-- upvalues: SignalsModule (copy), T (copy), LocalUserIdStore (copy), ApplyPendingReactionModule (copy), areReactionListsEqual (copy), GetEmojiSetsStoreModule (copy), DashModule (copy)
	local T1 = {}
	local T2 = {}
	local T3 = {}
	
	return {
		getDisplayReactions = function(Key)
			-- upvalues: T1 (copy), SignalsModule (upval), p1 (copy), T (upval), LocalUserIdStore (upval), ApplyPendingReactionModule (upval), areReactionListsEqual (upval)
			local Entry = T1[Key]
			
			if Entry == nil then
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: p1 (upval), Key (copy), T (upval), LocalUserIdStore (upval), ApplyPendingReactionModule (upval)
					local MessageReactions = p1.getMessageReactions(Key, p2)
					
					if MessageReactions == nil then
						return T
					else
						return ApplyPendingReactionModule(MessageReactions, (tonumber(LocalUserIdStore.getCurrentUserId(p2))))
					end
				end, areReactionListsEqual)
				T1[Key] = Computed
				
				return Computed
			else
				return Entry
			end
		end,
		getReactionCounts = function(Key)
			-- upvalues: T2 (copy), T1 (copy), SignalsModule (upval), p1 (copy), T (upval), LocalUserIdStore (upval), ApplyPendingReactionModule (upval), areReactionListsEqual (upval), GetEmojiSetsStoreModule (upval), DashModule (upval)
			local Entry = T2[Key]
			
			if Entry ~= nil then
				return Entry
			end
			local Entry1 = T1[Key]
			local Entry11 = nil
			
			if Entry1 == nil then
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: p1 (upval), Key (copy), T (upval), LocalUserIdStore (upval), ApplyPendingReactionModule (upval)
					local MessageReactions = p1.getMessageReactions(Key, p2)
					
					if MessageReactions == nil then
						return T
					else
						return ApplyPendingReactionModule(MessageReactions, (tonumber(LocalUserIdStore.getCurrentUserId(p2))))
					end
				end, areReactionListsEqual)
				T1[Key] = Computed
				Entry11 = Computed
			else
				Entry11 = Entry1
			end
			local Computed = SignalsModule.createComputed(function(p2)
				-- upvalues: GetEmojiSetsStoreModule (upval), Entry11 (copy)
				local v1 = GetEmojiSetsStoreModule(p2)
				local NewCounts = {}
				local Flag = false
				
				for _, Value in Entry11(p2) do
					local ReactionType = v1.getReactionType(Value.emote_id, p2)
					
					if ReactionType ~= nil and Value.count > 0 then
						NewCounts[ReactionType] = (NewCounts[ReactionType] or 0) + Value.count
						Flag = true
					end
				end
				return if Flag then NewCounts else nil
			end, DashModule.shallowEqual)
			T2[Key] = Computed
			
			return Computed
		end,
		getHasReactions = function(Key)
			-- upvalues: T3 (copy), T2 (copy), T1 (copy), SignalsModule (upval), p1 (copy), T (upval), LocalUserIdStore (upval), ApplyPendingReactionModule (upval), areReactionListsEqual (upval), GetEmojiSetsStoreModule (upval), DashModule (upval)
			local Entry = T3[Key]
			
			if Entry ~= nil then
				return Entry
			end
			local Entry1 = T2[Key]
			local Callback1 = nil
			
			if Entry1 == nil then
				local Entry2 = T1[Key]
				local Callback = nil
				
				if Entry2 == nil then
					local Computed = SignalsModule.createComputed(function(p2)
						-- upvalues: p1 (upval), Key (copy), T (upval), LocalUserIdStore (upval), ApplyPendingReactionModule (upval)
						local MessageReactions = p1.getMessageReactions(Key, p2)
						
						if MessageReactions == nil then
							return T
						else
							return ApplyPendingReactionModule(MessageReactions, (tonumber(LocalUserIdStore.getCurrentUserId(p2))))
						end
					end, areReactionListsEqual)
					T1[Key] = Computed
					Callback = Computed
				else
					Callback = Entry2
				end
				local Computed = SignalsModule.createComputed(function(p2)
					-- upvalues: GetEmojiSetsStoreModule (upval), Callback (copy)
					local v1 = GetEmojiSetsStoreModule(p2)
					local NewCounts = {}
					local Flag = false
					
					for _, Value in Callback(p2) do
						local ReactionType = v1.getReactionType(Value.emote_id, p2)
						
						if ReactionType ~= nil and Value.count > 0 then
							NewCounts[ReactionType] = (NewCounts[ReactionType] or 0) + Value.count
							Flag = true
						end
					end
					return if Flag then NewCounts else nil
				end, DashModule.shallowEqual)
				T2[Key] = Computed
				Callback1 = Computed
			else
				Callback1 = Entry1
			end
			local Computed = SignalsModule.createComputed(function(p2): boolean
				-- upvalues: Callback1 (copy)
				return Callback1(p2) ~= nil
			end)
			T3[Key] = Computed
			
			return Computed
		end,
		evictMessages = function(List)
			-- upvalues: T1 (copy), T2 (copy), T3 (copy)
			for _, Value in List do
				T1[Value] = nil
				T2[Value] = nil
				T3[Value] = nil
			end
		end
	}
end