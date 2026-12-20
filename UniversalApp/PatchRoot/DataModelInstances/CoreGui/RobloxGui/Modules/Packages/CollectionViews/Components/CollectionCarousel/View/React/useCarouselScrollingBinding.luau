local TypedReactModule = require(script:FindFirstAncestor("CollectionViews").Parent.TypedReact.TypedReact)
local RunService = game:GetService("RunService")

return function(p1, p2)
	-- upvalues: TypedReactModule (copy), RunService (copy)
	local UseBindingResult, UseBindingResult2 = TypedReactModule.useBinding(false)
	TypedReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), UseBindingResult2 (copy), RunService (upval)
		local Current = p1.current
		
		if p2 and Current ~= nil then
			local Total = 0
			local HeartbeatConnection = nil
			local Connection = Current:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
				-- upvalues: Total (ref), HeartbeatConnection (ref), UseBindingResult2 (upval), RunService (upval)
				Total = 0.01
				
				if HeartbeatConnection == nil then
					UseBindingResult2(true)
					HeartbeatConnection = RunService.Heartbeat:Connect(function(DeltaTime: number)
						-- upvalues: Total (upval), UseBindingResult2 (upval), HeartbeatConnection (upval)
						Total -= DeltaTime
						
						if Total <= 0 then
							UseBindingResult2(false)
							
							if HeartbeatConnection then
								HeartbeatConnection:Disconnect()
								HeartbeatConnection = nil
							end
						end
					end)
				end
			end)
			
			return function()
				-- upvalues: Connection (copy), HeartbeatConnection (ref)
				Connection:Disconnect()
				
				if HeartbeatConnection then
					HeartbeatConnection:Disconnect()
				end
			end
		else
			return nil
		end
	end, { p1, p2 })
	
	return UseBindingResult
end