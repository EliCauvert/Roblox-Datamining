-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.4ms ]]

local ReactModule = require(script:FindFirstAncestor("Moments").Parent.React)

return function(p1, Frame)
	-- upvalues: ReactModule (copy)
	local UseBindingResult, UseBindingResult2 = ReactModule.useBinding(0)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), Frame (copy), UseBindingResult2 (copy)
		local Current = p1.current
		
		if Current == nil then return end
		local function update() --[[ Line: 23 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Current (copy), Frame (upval), UseBindingResult2 (upval)
			local Y: number = Current.AbsolutePosition.Y
			local NewY = Y + Current.AbsoluteWindowSize.Y
			
			if Frame ~= nil then
				NewY = math.min(NewY, Frame.AbsolutePosition.Y)
			end
			UseBindingResult2((math.max(0, NewY - Y)))
		end
		
		
		
		
		update()
		local Connections = {
			Current:GetPropertyChangedSignal("AbsolutePosition"):Connect(update),
			Current:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(update)
		}
		
		if Frame ~= nil then
			table.insert(Connections, Frame:GetPropertyChangedSignal("AbsolutePosition"):Connect(update))
		end
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, { p1, Frame })
	
	return UseBindingResult
end