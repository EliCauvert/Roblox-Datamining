-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.3ms ]]

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local SignalsModule = require(MediaPlayback.Parent.Signals)
local _ = require(MediaPlayback.Stores.getAudioPlaybackStore.types)
local CreateSignalFunction = SignalsModule.createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	local Signal1, Signal2_1 = CreateSignalFunction({})
	
	local function getRelativeIndex(p1, p2) --[[ Line: 13 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Signal1 (copy), Signal (copy)
		local SignalResultEntry = Signal1(false)[tostring(p1)]
		
		return if SignalResultEntry then Signal(false)[SignalResultEntry + p2] else nil
	end
	
	return {
		get = Signal,
		set = function(List)
			-- upvalues: Signal2 (copy), Signal2_1 (copy)
			Signal2(List)
			local T = {}
			
			for i, Value in List do
				T[tostring(Value)] = i
			end
			Signal2_1(T)
		end,
		getNext = function(p1)
			-- upvalues: Signal1 (copy), Signal (copy), getRelativeIndex (copy)
			return getRelativeIndex(p1, 1)
		end,
		getPrev = function(p1)
			-- upvalues: Signal1 (copy), Signal (copy), getRelativeIndex (copy)
			return getRelativeIndex(p1, -1)
		end
	}
end