-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Parent = script.Parent
local SignalsModule = require(Parent.Parent.Signals)
local _ = require(Parent.HttpStoreTypes)

return function()
	-- upvalues: SignalsModule (copy)
	local T = {}
	
	local function getOrCreateResponse(Key, Config)
		-- upvalues: T (ref), SignalsModule (upval)
		if not T[Key] then
			local Signal, Signal2 = SignalsModule.createSignal({ status = "NotStarted", config = Config })
			T[Key] = { get = Signal, set = Signal2 }
		end
		return T[Key]
	end
	
	return {
		fetch = function(p1, p2)
			-- upvalues: getOrCreateResponse (copy)
			return getOrCreateResponse(p1 or p2.Url, p2).get, function() end
		end,
		cancelAll = function() end,
		setResponse = function(Key, p1)
			-- upvalues: T (ref), SignalsModule (upval)
			if T[Key] then
				T[Key].set(p1)
			else
				local Signal, Signal2 = SignalsModule.createSignal(p1)
				T[Key] = { get = Signal, set = Signal2 }
			end
		end,
		reset = function()
			-- upvalues: T (ref)
			T = {}
		end
	}
end