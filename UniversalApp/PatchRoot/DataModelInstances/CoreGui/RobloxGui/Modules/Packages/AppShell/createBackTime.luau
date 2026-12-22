local ShellHealthTelemetryModule = require(script.Parent.Generated.ShellHealthTelemetry)

return function(p1)
	-- upvalues: ShellHealthTelemetryModule (copy)
	local OnFrameResult = nil
	
	return {
		changed = function(p2, p3)
			-- upvalues: OnFrameResult (ref), p1 (copy), ShellHealthTelemetryModule (upval)
			local Callback: () -> () = OnFrameResult
			OnFrameResult = nil
			
			if Callback ~= nil then
				Callback()
			end
			if p3 == "back" then
				local NowResult = p1.clock.now()
				OnFrameResult = p1.onFrame(function()
					-- upvalues: p1 (upval), p2 (copy), OnFrameResult (upval), ShellHealthTelemetryModule (upval), NowResult (copy)
					if p1.isShown(p2) then
						local Callback: () -> () = OnFrameResult
						OnFrameResult = nil
						
						if Callback ~= nil then
							Callback()
						end
						ShellHealthTelemetryModule.sendLuaAppNavigation_BackTime((p1.clock.now() - NowResult) * 1000, { route = p2.name })
					end
				end)
				
				return
			end
		end,
		stop = function()
			-- upvalues: OnFrameResult (ref)
			local Callback: () -> () = OnFrameResult
			OnFrameResult = nil
			
			if Callback ~= nil then
				Callback()
			end
		end
	}
end