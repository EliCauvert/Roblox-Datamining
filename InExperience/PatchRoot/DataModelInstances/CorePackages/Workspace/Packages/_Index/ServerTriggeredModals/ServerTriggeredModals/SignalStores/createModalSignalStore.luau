-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local SignalsModule = require(Parent.Signals)
local _ = require(Parent.ServerDrivenUi)
local _ = require(ServerTriggeredModals.EntryPoint)

return function()
	-- upvalues: SignalsModule (copy)
	local T = {}
	
	local function getOrCreateEntry(Key)
		-- upvalues: T (copy), SignalsModule (upval)
		local Entry = T[Key]
		
		if Entry == nil then
			local Signal, Signal2 = SignalsModule.createSignal(nil)
			local Signal1, Signal2_1 = SignalsModule.createSignal(false)
			local Signal3, Signal2_2 = SignalsModule.createSignal(false)
			Entry = {
				metadata = { get = Signal, set = Signal2 },
				hasShown = { get = Signal1, set = Signal2_1 },
				primaryHandlerClaimed = { get = Signal3, set = Signal2_2 }
			}
			T[Key] = Entry
		end
		return Entry
	end
	
	return {
		getMetadataGetter = function(p1)
			-- upvalues: getOrCreateEntry (copy)
			return getOrCreateEntry(p1).metadata.get
		end,
		setMetadata = function(p1, p2)
			-- upvalues: getOrCreateEntry (copy)
			getOrCreateEntry(p1).metadata.set(p2)
		end,
		getHasShownGetter = function(p1)
			-- upvalues: getOrCreateEntry (copy)
			return getOrCreateEntry(p1).hasShown.get
		end,
		setHasShown = function(p1, p2)
			-- upvalues: getOrCreateEntry (copy)
			getOrCreateEntry(p1).hasShown.set(p2)
		end,
		getPrimaryHandlerClaimedGetter = function(p1)
			-- upvalues: getOrCreateEntry (copy)
			return getOrCreateEntry(p1).primaryHandlerClaimed.get
		end,
		tryClaimPrimaryHandler = function(p1): boolean
			-- upvalues: getOrCreateEntry (copy)
			local OrCreateEntry = getOrCreateEntry(p1)
			
			if OrCreateEntry.primaryHandlerClaimed.get() then
				return false
			else
				OrCreateEntry.primaryHandlerClaimed.set(true)
				
				return true
			end
		end,
		releasePrimaryHandler = function(p1)
			-- upvalues: getOrCreateEntry (copy)
			getOrCreateEntry(p1).primaryHandlerClaimed.set(false)
		end
	}
end