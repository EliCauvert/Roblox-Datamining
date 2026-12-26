-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.2ms ]]

local SignalsModule = require(script:FindFirstAncestor("AvatarExperienceAnalytics").Parent.Signals)
local CreateSignalFunction = SignalsModule.createSignal

return SignalsModule.createComputed(function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction(false)
	local T = {}
	
	return {
		isEntered = Signal,
		enqueue = function(Key, p1)
			-- upvalues: T (ref)
			local Entry = T[Key]
			
			if not Entry then
				Entry = {}
				T[Key] = Entry
			end
			table.insert(Entry, p1)
		end,
		takePending = function(Key)
			-- upvalues: T (ref)
			if Key ~= nil then
				local Entry = T[Key] or {}
				T[Key] = nil
				
				return Entry
			end
			local List = {}
			
			for _, Value in T do
				for _, Value1 in Value do
					table.insert(List, Value1)
				end
			end
			T = {}
			
			return List
		end,
		markEntered = function()
			-- upvalues: Signal2 (copy)
			Signal2(true)
		end,
		reset = function()
			-- upvalues: Signal2 (copy), T (ref)
			Signal2(false)
			T = {}
		end
	}
end)