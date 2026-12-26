-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local ReactModule = require(script:FindFirstAncestor("BuildExperience").Parent.React)

return function(p1, p2, Callback)
	-- upvalues: ReactModule (copy)
	ReactModule.useEffect(function()
		-- upvalues: p1 (copy), p2 (copy), Callback (copy)
		local Current = p1.current
		
		if Current == nil then return end
		local function checkDistanceToEnd() --[[ Line: 19 | Recovered 1 call inlined by the compiler ]]
			-- upvalues: Current (copy), p2 (upval), Callback (upval)
			local Y = Current.AbsoluteWindowSize.Y
			
			if Current.AbsoluteCanvasSize.Y - Y - Current.CanvasPosition.Y <= Y * p2 then
				Callback()
			end
		end
		
		local Connections = {}
		
		for _, PropertyName in {
			"CanvasPosition",
			"AbsoluteCanvasSize",
			"AbsoluteWindowSize"
		} do
			table.insert(Connections, Current:GetPropertyChangedSignal(PropertyName):Connect(checkDistanceToEnd))
		end
		checkDistanceToEnd()
		return function()
			-- upvalues: Connections (copy)
			for _, Connection in Connections do
				Connection:Disconnect()
			end
		end
	end, { p1, p2, Callback })
end