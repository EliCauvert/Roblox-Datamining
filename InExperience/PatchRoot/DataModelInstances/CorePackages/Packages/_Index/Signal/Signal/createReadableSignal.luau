-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CreateSignalModule = require(script.Parent.createSignal)

return function(p1)
	-- upvalues: CreateSignalModule (copy)
	local SignalModule, SignalModule2 = CreateSignalModule()
	local v1 = p1
	
	return {
		subscribe = function(_, p2)
			-- upvalues: SignalModule (copy)
			return SignalModule:subscribe(p2)
		end,
		getValue = function(_)
			-- upvalues: v1 (ref)
			return v1
		end
	}, function(p2)
		-- upvalues: v1 (ref), SignalModule2 (copy)
		v1 = p2
		SignalModule2(p2)
	end
end