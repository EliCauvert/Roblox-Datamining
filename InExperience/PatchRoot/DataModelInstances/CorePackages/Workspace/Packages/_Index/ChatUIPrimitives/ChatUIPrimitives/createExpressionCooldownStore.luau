-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local CreateSignalFunction = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.Signals).createSignal

return function()
	-- upvalues: CreateSignalFunction (copy)
	local Signal, Signal2 = CreateSignalFunction({})
	
	local function setDeadline(Key, p1) --[[ Line: 33 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Signal (copy), Signal2 (copy)
		local Copy = table.clone(Signal(false))
		
		if p1 == nil then
			Copy[Key] = nil
		else
			Copy[Key] = p1
		end
		Signal2(Copy)
	end
	
	return {
		getCooldownEndsAtByKey = Signal,
		getCooldownEndsAt = function(p1)
			-- upvalues: Signal (copy)
			return Signal(false)[p1]
		end,
		startCooldown = function(Key, p1)
			-- upvalues: Signal (copy), Signal2 (copy), setDeadline (copy)
			setDeadline(Key, p1)
			task.delay(math.max(0, p1 - os.clock()), function()
				-- upvalues: Key (copy), Signal (upval), p1 (copy), Signal2 (upval)
				if Signal(false)[Key] == p1 then
					local Copy = table.clone(Signal(false))
					Copy[Key] = nil
					Signal2(Copy)
				end
			end)
		end,
		clearCooldown = function(Key)
			-- upvalues: Signal (copy), Signal2 (copy)
			local Copy = table.clone(Signal(false))
			Copy[Key] = nil
			Signal2(Copy)
		end,
		_resetForTesting = function()
			-- upvalues: Signal2 (copy)
			Signal2({})
		end
	}
end