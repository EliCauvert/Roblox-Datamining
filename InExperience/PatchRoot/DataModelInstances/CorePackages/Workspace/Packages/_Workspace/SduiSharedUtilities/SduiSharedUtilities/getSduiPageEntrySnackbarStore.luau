-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.7ms ]]

local SignalsModule = require(script:FindFirstAncestor("SduiSharedUtilities").Parent.Signals)

local function createSduiPageEntrySnackbarStore()
	-- upvalues: SignalsModule (copy)
	local T = {}
	
	return {
		getSignal = function(Key)
			-- upvalues: T (copy), SignalsModule (upval)
			local Entry = T[Key]
			
			if Entry then
				return Entry.get
			else
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				T[Key] = { get = Signal, set = Signal2 }
				
				return Signal
			end
		end,
		show = function(Key, p1)
			-- upvalues: T (copy), SignalsModule (upval)
			local Entry = T[Key]
			
			if Entry then
				Entry.set(p1)
			else
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				T[Key] = { get = Signal, set = Signal2 }
				Signal2(p1)
			end
		end,
		hide = function(Key)
			-- upvalues: T (copy), SignalsModule (upval)
			local Entry = T[Key]
			
			if Entry then
				Entry.set(nil)
			else
				local Signal, Signal2 = SignalsModule.createSignal(nil)
				T[Key] = { get = Signal, set = Signal2 }
				Signal2(nil)
			end
		end
	}
end

local v1 = nil

return function()
	-- upvalues: v1 (ref), createSduiPageEntrySnackbarStore (copy)
	if v1 == nil then
		v1 = createSduiPageEntrySnackbarStore()
	end
	return v1
end