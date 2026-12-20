local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)

return function(p1)
	-- upvalues: ShellHealthTelemetryModule (copy)
	local OnFrameResult = nil
	local DelayResult = nil
	
	local function sample(Name)
		-- upvalues: p1 (copy), ShellHealthTelemetryModule (upval)
		local Memory = p1.readMemory()
		
		for _, value in {
			{ scope = "luaHeap", megabytes = Memory.luaHeapMB },
			{ scope = "total", megabytes = Memory.totalMemoryMB }
		} do
			if value.megabytes ~= nil then
				ShellHealthTelemetryModule.sendLuaAppPage_MemoryMB(value.megabytes, { route = Name, scope = value.scope })
			end
		end
	end
	
	local function scheduleNext(Name)
		-- upvalues: DelayResult (ref), p1 (copy), sample (copy), scheduleNext (copy)
		DelayResult = p1.clock.delay(30, function()
			-- upvalues: sample (upval), Name (copy), scheduleNext (upval)
			sample(Name)
			scheduleNext(Name)
		end)
	end
	
	return {
		changed = function(p2)
			-- upvalues: OnFrameResult (ref), DelayResult (ref), p1 (copy), sample (copy), scheduleNext (copy)
			local Callback: () -> () = OnFrameResult
			local Callback1: () -> () = DelayResult
			OnFrameResult = nil
			DelayResult = nil
			
			if Callback ~= nil then
				Callback()
			end
			if Callback1 ~= nil then
				Callback1()
			end
			OnFrameResult = p1.onFrame(function()
				-- upvalues: p1 (upval), p2 (copy), OnFrameResult (upval), sample (upval), DelayResult (upval), scheduleNext (upval)
				if p1.isShown(p2) then
					local Callback: () -> () = OnFrameResult
					OnFrameResult = nil
					
					if Callback ~= nil then
						Callback()
					end
					sample(p2.name)
					local Name = p2.name
					DelayResult = p1.clock.delay(30, function()
						-- upvalues: sample (upval), Name (copy), scheduleNext (upval)
						sample(Name)
						scheduleNext(Name)
					end)
				end
			end)
		end,
		stop = function()
			-- upvalues: OnFrameResult (ref), DelayResult (ref)
			local Callback: () -> () = OnFrameResult
			local Callback1: () -> () = DelayResult
			OnFrameResult = nil
			DelayResult = nil
			
			if Callback ~= nil then
				Callback()
			end
			if Callback1 ~= nil then
				Callback1()
			end
		end
	}
end