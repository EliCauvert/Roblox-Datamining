-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local SignalsModule = require(script:FindFirstAncestor("AvatarExperienceSlotBasedEditor").Parent.Signals)

return function()
	-- upvalues: SignalsModule (copy)
	local Signal, Signal2 = SignalsModule.createSignal(nil)
	local Signal1, Signal2_1 = SignalsModule.createSignal(nil)
	local Signal3, Signal2_2 = SignalsModule.createSignal({})
	local T = {}
	
	return {
		getStartTime = Signal,
		getEndTime = Signal1,
		getThumbnailMap = Signal3,
		getAnyLoaded = SignalsModule.createComputed(function(p1): boolean
			-- upvalues: Signal3 (copy)
			for _, Value in Signal3(p1) do
				if Value then
					return true
				end
			end
			return false
		end),
		getIsLoaded = function(Key)
			-- upvalues: T (copy), SignalsModule (upval), Signal3 (copy)
			local Entry = T[Key]
			
			if Entry then
				return Entry
			else
				local Computed = SignalsModule.createComputed(function(p2): boolean
					-- upvalues: Signal3 (upval), Key (copy)
					return Signal3(p2)[Key] == true
				end)
				T[Key] = Computed
				
				return Computed
			end
		end,
		startTracking = function()
			-- upvalues: Signal2 (copy), Signal2_1 (copy), Signal2_2 (copy)
			Signal2(os.clock())
			Signal2_1(nil)
			Signal2_2({})
		end,
		appendThumbnail = function(Key)
			-- upvalues: Signal3 (copy), Signal2_2 (copy)
			local SignalResult = Signal3(false)
			
			if SignalResult[Key] == nil then
				local Copy = table.clone(SignalResult)
				Copy[Key] = false
				Signal2_2(Copy)
			end
		end,
		setThumbnailLoaded = function(Key)
			-- upvalues: Signal3 (copy), Signal2_2 (copy)
			local SignalResult = Signal3(false)
			
			if SignalResult[Key] ~= true then
				local Copy = table.clone(SignalResult)
				Copy[Key] = true
				Signal2_2(Copy)
			end
		end,
		endTracking = function()
			-- upvalues: Signal2_1 (copy)
			Signal2_1(os.clock())
		end
	}
end