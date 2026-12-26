-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.0ms ]]

local Parent = script:FindFirstAncestor("AppChat").Parent
local _ = require(Parent.AppChatNetworking)
local DataHydrationModule = require(Parent.DataHydration)
local _ = require(Parent.Signals)
local T = {}

return function()
	-- upvalues: DataHydrationModule (copy), T (copy)
	local DataCache = DataHydrationModule.createDataCache()
	local T1 = {}
	
	return {
		getMessageReactions = function(p1, p2)
			-- upvalues: DataCache (copy)
			return DataCache.getItem(p1).data(p2)
		end,
		hasMessageReactions = function(p1): boolean
			-- upvalues: T1 (copy), DataCache (copy)
			return T1[p1] ~= nil and DataCache.getItem(p1).data(false) ~= nil
		end,
		ingestMessageReactions = function(List)
			-- upvalues: DataCache (copy), T (upval), T1 (copy)
			local T2 = {}
			
			for _, Value in List do
				local DataResult = DataCache.getItem(Value.id).data(false)
				T2[Value.id] = {
					reactions = Value.reactions or T,
					pending = if DataResult then DataResult.pending else nil
				}
				T1[Value.id] = true
			end
			DataCache.replaceItems(T2)
		end,
		setPendingReaction = function(Key, Pending)
			-- upvalues: DataCache (copy), T (upval), T1 (copy)
			local DataResult = DataCache.getItem(Key).data(false)
			
			if DataResult ~= nil or Pending ~= nil then
				DataCache.replaceItem(Key, {
					reactions = if DataResult then DataResult.reactions else T,
					pending = Pending
				})
				T1[Key] = true
			end
		end,
		setConfirmedReactions = function(p1, Reactions)
			-- upvalues: DataCache (copy)
			local DataResult = DataCache.getItem(p1).data(false)
			
			if DataResult ~= nil then
				DataCache.replaceItem(p1, { reactions = Reactions, pending = DataResult.pending })
			end
		end,
		evictMessageReactions = function(List)
			-- upvalues: T1 (copy), DataCache (copy)
			for _, Value in List do
				if T1[Value] ~= nil and DataCache.getItem(Value).data(false) ~= nil then
					DataCache.replaceItem(Value, nil)
				end
			end
		end,
		clear = DataCache.clear,
		dispose = DataCache.dispose
	}
end